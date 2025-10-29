// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MediTrack {

    // Struct to store patient vital records
    struct VitalRecord {
        uint256 heartRate;
        uint256 bloodPressure;
        uint256 temperature;
        uint256 timestamp; // record creation time
    }

    // Mapping of patient wallet -> list of vital records
    mapping(address => VitalRecord[]) private patientRecords;

    // Event for when new vitals are added
    event VitalsAdded(
        address indexed patient,
        uint256 heartRate,
        uint256 bloodPressure,
        uint256 temperature,
        uint256 timestamp
    );

    // Function to add new vitals
    function addVitals(
        uint256 heartRate,
        uint256 bloodPressure,
        uint256 temperature
    ) public {
        // Create new record
        VitalRecord memory record = VitalRecord(
            heartRate,
            bloodPressure,
            temperature,
            block.timestamp
        );

        // Save record for sender
        patientRecords[msg.sender].push(record);

        // Emit event
        emit VitalsAdded(msg.sender, heartRate, bloodPressure, temperature, block.timestamp);
    }

    // Function to get all vitals of a patient (caller only sees their own)
    function getMyVitals() public view returns (VitalRecord[] memory) {
        return patientRecords[msg.sender];
    }
}
