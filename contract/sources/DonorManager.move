module BloodDonation::DonorManager {
    use std::vector;
    use std::string;
    use std::debug;
    use std::signer;

    /// Struct to store donor details
    struct Donor has copy, drop, store {
        name: string::String,
        age: u8,
        blood_group: string::String,
        weight: u16,
        last_donation: string::String,
        contact: string::String,
        medical_history: string::String,
    }

    /// Resource to store all donors
    struct DonorList has key {
        donors: vector::Vector<Donor>,
    }

    /// Initialize the DonorList resource under the account
    public entry fun init(account: &signer) {
        move_to(account, DonorList { donors: vector::empty<Donor>() });
    }

    /// Add a new donor
    public entry fun add_donor(
        account: &signer,
        name: string::String,
        age: u8,
        blood_group: string::String,
        weight: u16,
        last_donation: string::String,
        contact: string::String,
        medical_history: string::String
    ) {
        let donor = Donor {
            name,
            age,
            blood_group,
            weight,
            last_donation,
            contact,
            medical_history
        };
        let donor_list = borrow_global_mut<DonorList>(signer::address_of(account));
        vector::push_back(&mut donor_list.donors, donor);
    }

    /// Display all donors in the console
    public fun display_donors(account: address) {
        let donor_list = borrow_global<DonorList>(account);
        let donors_ref = &donor_list.donors;
        let len = vector::length(donors_ref);
        let mut i = 0
        while (i < len) {
            let donor = vector::borrow(donors_ref, i);
            debug::print(&string::utf8(b"Donor Details:"));
            debug::print(&donor.name);
            debug::print(&string::utf8(b", Age: "));
            debug::print(&u8::to_string(donor.age));
            debug::print(&string::utf8(b", Blood Group: "));
            debug::print(&donor.blood_group);
            debug::print(&string::utf8(b", Weight: "));
            debug::print(&u16::to_string(donor.weight));
            debug::print(&string::utf8(b", Last Donation: "));
            debug::print(&donor.last_donation);
            debug::print(&string::utf8(b", Contact: "));
            debug::print(&donor.contact);
            debug::print(&string::utf8(b", Medical History: "));
            debug::print(&donor.medical_history);
            debug::print(&string::utf8(b"\n"));
            i = i + 1;
        }
    }
}
