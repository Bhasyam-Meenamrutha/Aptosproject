module blood_donation::DonorModule {
    use std::signer;
    use std::string::String;
    use aptos_std::table::{Self, Table};

    const ENOT_INITIALIZED: u64 = 1;
    const EDONOR_ALREADY_EXISTS: u64 = 2;
    const EDONOR_NOT_FOUND: u64 = 3;

    struct Donor has copy, drop, store {
        id: u64,
        name: String,
        age: u8,
        blood_group: String,
        weight: u16,
        last_donation: String,
        contact: String,
        medical_history: String,
    }

    struct DonorList has key {
        donors: Table<u64, Donor>,
        counter: u64,
    }

    public entry fun initialize_list(account: &signer) {
        let list = DonorList {
            donors: table::new(),
            counter: 0,
        };
        move_to(account, list);
    }

    public entry fun add_donor(
        account: &signer,
        name: String,
        age: u8,
        blood_group: String,
        weight: u16,
        last_donation: String,
        contact: String,
        medical_history: String
    ) acquires DonorList {
        let addr = signer::address_of(account);
        assert!(exists<DonorList>(addr), ENOT_INITIALIZED);

        let donor_list = borrow_global_mut<DonorList>(addr);
        let id = donor_list.counter + 1;

        let donor = Donor {
            id,
            name,
            age,
            blood_group,
            weight,
            last_donation,
            contact,
            medical_history,
        };

        table::add(&mut donor_list.donors, id, donor);
        donor_list.counter = id;
    }

    // public fun get_donor_info(account: address, id: u64): (u64, String, String) acquires DonorList {
    //     assert!(exists<DonorList>(account), ENOT_INITIALIZED);
    //     let donor_list = borrow_global<DonorList>(account);
    //     assert!(table::contains(&donor_list.donors, id), EDONOR_NOT_FOUND);
    //     let donor = table::borrow(&donor_list.donors, id);
    //     (donor.id, donor.name, donor.blood_group)
    // }
}
