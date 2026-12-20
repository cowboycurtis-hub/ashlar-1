DO $$
BEGIN
  IF current_setting('ashlar.seed_session_id', true) IS NULL THEN
    RAISE EXCEPTION 'Set ashlar.seed_session_id before running the sample-data script';
  END IF;
END;
$$;

INSERT INTO "Product" (
  "ProductId", "LogicalEntityId", "VersionNumber", "Name", "Description", "Owner", "Status",
  "IsActive", "CreatedDate", "CreatedBy", "LastEditedDate", "LastEditedBy", "ChangeSource"
)
VALUES
  (
    '360df522-7d2c-4f21-9289-332a80d81ae4',
    '360df522-7d2c-4f21-9289-332a80d81ae4',
    1,
    'Stockroom',
    'Inventory and fulfillment software for warehouse and operations teams.',
    'Warehouse Operations',
    'Active',
    TRUE,
    now(),
    current_setting('ashlar.seed_session_id')::uuid,
    now(),
    current_setting('ashlar.seed_session_id')::uuid,
    'migration'
  ),
  (
    '79be8a34-4925-44f0-9734-17f3da819eae',
    '79be8a34-4925-44f0-9734-17f3da819eae',
    1,
    'LedgerFlow',
    'A workspace for managing invoices, approvals, and payments.',
    'Finance Systems',
    'Active',
    TRUE,
    now() - INTERVAL '1 second',
    current_setting('ashlar.seed_session_id')::uuid,
    now() - INTERVAL '1 second',
    current_setting('ashlar.seed_session_id')::uuid,
    'migration'
  ),
  (
    'c183033f-62a8-4cc5-b214-a70004e66283',
    'c183033f-62a8-4cc5-b214-a70004e66283',
    1,
    'Service Desk',
    'A self-service portal for customer requests and support teams.',
    'Customer Support',
    'Active',
    TRUE,
    now() - INTERVAL '2 seconds',
    current_setting('ashlar.seed_session_id')::uuid,
    now() - INTERVAL '2 seconds',
    current_setting('ashlar.seed_session_id')::uuid,
    'migration'
  );

INSERT INTO "Attribute" (
  "AttributeId", "LogicalEntityId", "Name", "Description", "BusinessImpact", "Priority", "IsActive",
  "CreatedBy", "LastEditedBy", "ChangeSource"
)
VALUES
  ('a2d628a3-16f3-43da-b4b3-8ac08cc5e5ce', 'a2d628a3-16f3-43da-b4b3-8ac08cc5e5ce', 'Accuracy', 'Keeps stock counts, invoice totals, and operational reports consistent with source records.', 'Trustworthy decisions', 1, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('dda4db2e-8838-4044-b7a2-0fe927fe67f2', 'dda4db2e-8838-4044-b7a2-0fe927fe67f2', 'Reliability', 'Keeps essential workflows available and protects work from unexpected service interruptions.', 'Operational continuity', 1, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('7fa6ff52-8d8c-4df2-8dcf-d9b4c8752390', '7fa6ff52-8d8c-4df2-8dcf-d9b4c8752390', 'Ease of Use', 'Makes common tasks clear and efficient for both occasional and experienced users.', 'Staff productivity', 2, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('231d1112-c32f-4f28-b4c8-bfca0fe1fc1f', '231d1112-c32f-4f28-b4c8-bfca0fe1fc1f', 'Speed', 'Returns useful results quickly during high-volume operational work.', 'Workflow efficiency', 2, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('fa76bf05-3bbf-43dd-9197-d6b23022526d', 'fa76bf05-3bbf-43dd-9197-d6b23022526d', 'Security', 'Restricts sensitive financial and customer information to authorized people.', 'Data protection', 1, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('ac1afb97-9a76-4e5c-9934-b87f7ba44ef3', 'ac1afb97-9a76-4e5c-9934-b87f7ba44ef3', 'Accessibility', 'Supports people using assistive technologies and a range of input methods.', 'Inclusive service', 1, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration');

INSERT INTO "Component" (
  "ComponentId", "LogicalEntityId", "Name", "Description", "ComponentType", "Criticality", "IsActive",
  "CreatedBy", "LastEditedBy", "ChangeSource"
)
VALUES
  ('fc79559e-b79f-4bb2-91bb-9900f3b8a1bd', 'fc79559e-b79f-4bb2-91bb-9900f3b8a1bd', 'Inventory', 'Tracks on-hand quantities, stock adjustments, and storage locations.', 'Operations', 'High', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('41b5b470-598b-4f93-b473-84b4d18f938b', '41b5b470-598b-4f93-b473-84b4d18f938b', 'Order Fulfillment', 'Coordinates picking, packing, and shipment handoff for customer orders.', 'Workflow', 'High', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('cd7cb1a9-299f-49a1-bbf5-b05b00cb0f84', 'cd7cb1a9-299f-49a1-bbf5-b05b00cb0f84', 'Returns', 'Records returned goods and routes them for inspection or restocking.', 'Workflow', 'Medium', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('4fb721bf-6142-4236-8e66-6c8dba92bce2', '4fb721bf-6142-4236-8e66-6c8dba92bce2', 'Invoices', 'Captures supplier invoices and supports reconciliation against purchases.', 'Finance', 'High', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('b278325c-1509-4fd5-934c-59fe915b1de4', 'b278325c-1509-4fd5-934c-59fe915b1de4', 'Approvals', 'Routes payment requests through the appropriate review steps.', 'Workflow', 'High', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('561cd8c2-91e4-4ab0-b064-c5e5ec591abb', '561cd8c2-91e4-4ab0-b064-c5e5ec591abb', 'Payments', 'Submits approved payments and reports their processing state.', 'Finance', 'High', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('ceb8556f-017f-4d54-b31e-ee57cd53250c', 'ceb8556f-017f-4d54-b31e-ee57cd53250c', 'Request Portal', 'Collects customer requests and provides a status view for support cases.', 'Customer service', 'High', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration');

INSERT INTO "Capability" (
  "CapabilityId", "LogicalEntityId", "Name", "Description", "IsActive",
  "CreatedBy", "LastEditedBy", "ChangeSource"
)
VALUES
  ('2b2939a8-c713-49ba-bc8a-dd75d89caed5', '2b2939a8-c713-49ba-bc8a-dd75d89caed5', 'Adjust stock quantities', 'Record a count adjustment with a reason and make the updated quantity visible to the warehouse team.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('7683f252-b75d-49c7-911d-a442b478da3b', '7683f252-b75d-49c7-911d-a442b478da3b', 'Find items by location', 'Locate an item by warehouse, aisle, and bin before starting a pick.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('d6225de2-91d6-4496-8427-3af1b802ae11', 'd6225de2-91d6-4496-8427-3af1b802ae11', 'Allocate inventory to an order', 'Reserve available stock for an order and prevent double allocation.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('41453f7b-bff2-4e88-bd17-c399feb22cce', '41453f7b-bff2-4e88-bd17-c399feb22cce', 'Recover from a shipment delay', 'Identify delayed shipments and notify the team of the recovery plan.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('ed2d5a72-3ee8-46d2-9310-4606b2e77158', 'ed2d5a72-3ee8-46d2-9310-4606b2e77158', 'Process returned items', 'Log a return, assess the item, and route it to restock or inspection.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('3c6e31c1-f86e-45ff-819f-f342cdf4b333', '3c6e31c1-f86e-45ff-819f-f342cdf4b333', 'Reconcile inventory counts', 'Compare a physical count with the recorded quantity and resolve discrepancies.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('d6bd60a0-1062-4ceb-be3a-5eb51576c5f2', 'd6bd60a0-1062-4ceb-be3a-5eb51576c5f2', 'Review an invoice', 'Match an invoice to its purchase order and flag unexpected charges.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('58cfac2e-7a86-43c4-a58f-e0edfb4e185d', '58cfac2e-7a86-43c4-a58f-e0edfb4e185d', 'Approve a payment', 'Review the payment details and record an approval decision.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('5e941484-7851-470a-8331-657a917b42a7', '5e941484-7851-470a-8331-657a917b42a7', 'Check payment status', 'Show whether a payment is queued, submitted, settled, or needs attention.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('e97ec3f5-b2ca-47d4-b060-a264c1868572', 'e97ec3f5-b2ca-47d4-b060-a264c1868572', 'Correct an invoice', 'Record an invoice correction with a traceable explanation for the finance team.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration');

INSERT INTO "ProductAttribute" (
  "ProductAttributeId", "LogicalEntityId", "VersionNumber", "ProductId", "AttributeId",
  "Priority", "Rationale",
  "IsActive", "CreatedBy", "LastEditedBy", "ChangeSource"
)
VALUES
  ('770b480c-c9c0-48fa-a5fd-f1f43007b8a0', '770b480c-c9c0-48fa-a5fd-f1f43007b8a0', 1, '360df522-7d2c-4f21-9289-332a80d81ae4', 'a2d628a3-16f3-43da-b4b3-8ac08cc5e5ce', 1, 'Accurate stock counts support replenishment and fulfillment decisions.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('d13ffe8d-cb1f-45bc-851b-d1b8a19d0759', 'd13ffe8d-cb1f-45bc-851b-d1b8a19d0759', 1, '360df522-7d2c-4f21-9289-332a80d81ae4', 'dda4db2e-8838-4044-b7a2-0fe927fe67f2', 1, 'Warehouse teams depend on the inventory workflow throughout each shift.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('b4d46dae-9ac5-46a9-b85f-88d5b35471bf', 'b4d46dae-9ac5-46a9-b85f-88d5b35471bf', 1, '360df522-7d2c-4f21-9289-332a80d81ae4', '7fa6ff52-8d8c-4df2-8dcf-d9b4c8752390', 2, 'Clear task flows reduce onboarding time for seasonal staff.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('f5c6b174-3ee5-4740-b6a8-8a4d9da6dd42', 'f5c6b174-3ee5-4740-b6a8-8a4d9da6dd42', 1, '360df522-7d2c-4f21-9289-332a80d81ae4', '231d1112-c32f-4f28-b4c8-bfca0fe1fc1f', 2, 'Fast lookups keep high-volume picking work moving.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('71c4cad6-d4b4-45a3-bd4d-35f03508406a', '71c4cad6-d4b4-45a3-bd4d-35f03508406a', 1, '79be8a34-4925-44f0-9734-17f3da819eae', 'a2d628a3-16f3-43da-b4b3-8ac08cc5e5ce', 1, 'Invoice totals and approval records must reconcile with source documents.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('3ede87b5-1c41-4589-8017-24d83ce6c9b5', '3ede87b5-1c41-4589-8017-24d83ce6c9b5', 1, '79be8a34-4925-44f0-9734-17f3da819eae', 'fa76bf05-3bbf-43dd-9197-d6b23022526d', 1, 'Payment and supplier information is restricted to authorized roles.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('31d4b204-846a-42ab-b17d-cc1caff23761', '31d4b204-846a-42ab-b17d-cc1caff23761', 1, '79be8a34-4925-44f0-9734-17f3da819eae', '7fa6ff52-8d8c-4df2-8dcf-d9b4c8752390', 2, 'A straightforward approval flow helps teams resolve requests promptly.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('5ce70020-b226-4a3d-ac73-15d2cd460cdd', '5ce70020-b226-4a3d-ac73-15d2cd460cdd', 1, 'c183033f-62a8-4cc5-b214-a70004e66283', 'ac1afb97-9a76-4e5c-9934-b87f7ba44ef3', 1, 'Customers should be able to submit and track a request with assistive technology.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('4801c394-8cb5-44c6-82e7-4d8973d67f47', '4801c394-8cb5-44c6-82e7-4d8973d67f47', 1, 'c183033f-62a8-4cc5-b214-a70004e66283', '231d1112-c32f-4f28-b4c8-bfca0fe1fc1f', 2, 'Quick status feedback reduces repeat contacts to the support team.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration');

INSERT INTO "ProductComponent" (
  "ProductComponentId", "LogicalEntityId", "VersionNumber", "ProductId", "ComponentId",
  "Priority", "Notes",
  "IsActive", "CreatedBy", "LastEditedBy", "ChangeSource"
)
VALUES
  ('0a1aa74c-f98e-4a09-9f79-0fc91fd1c54f', '0a1aa74c-f98e-4a09-9f79-0fc91fd1c54f', 1, '360df522-7d2c-4f21-9289-332a80d81ae4', 'fc79559e-b79f-4bb2-91bb-9900f3b8a1bd', 1, 'Maintains item identity, locations, and on-hand quantities.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('198f9d71-cd2c-45de-8339-a1e220585daf', '198f9d71-cd2c-45de-8339-a1e220585daf', 1, '360df522-7d2c-4f21-9289-332a80d81ae4', '41b5b470-598b-4f93-b473-84b4d18f938b', 1, 'Moves orders from allocation through shipment handoff.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('805f8479-cf63-482f-917e-dbec6cabac7f', '805f8479-cf63-482f-917e-dbec6cabac7f', 1, '360df522-7d2c-4f21-9289-332a80d81ae4', 'cd7cb1a9-299f-49a1-bbf5-b05b00cb0f84', 2, 'Provides a traceable path for returned and inspected items.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('f45afbb5-a095-42e0-846b-dd77d7961823', 'f45afbb5-a095-42e0-846b-dd77d7961823', 1, '79be8a34-4925-44f0-9734-17f3da819eae', '4fb721bf-6142-4236-8e66-6c8dba92bce2', 1, 'Captures and reconciles supplier invoice details.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('6c84af27-bc82-4268-a209-96830243a12f', '6c84af27-bc82-4268-a209-96830243a12f', 1, '79be8a34-4925-44f0-9734-17f3da819eae', 'b278325c-1509-4fd5-934c-59fe915b1de4', 1, 'Manages review and approval steps for finance requests.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('1d128d4a-c008-4700-b8ec-4070b4f09e11', '1d128d4a-c008-4700-b8ec-4070b4f09e11', 1, '79be8a34-4925-44f0-9734-17f3da819eae', '561cd8c2-91e4-4ab0-b064-c5e5ec591abb', 1, 'Submits approved transactions and tracks settlement status.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('18c84156-4bd8-491f-884a-915c3c3f4d6d', '18c84156-4bd8-491f-884a-915c3c3f4d6d', 1, 'c183033f-62a8-4cc5-b214-a70004e66283', 'ceb8556f-017f-4d54-b31e-ee57cd53250c', 1, 'Provides a single place for customers to submit and follow support requests.', TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration');

INSERT INTO "ComponentCapability" (
  "ComponentCapabilityId", "LogicalEntityId", "VersionNumber", "ComponentId", "CapabilityId",
  "Importance",
  "IsActive", "CreatedBy", "LastEditedBy", "ChangeSource"
)
VALUES
  ('7c253064-0330-4ca7-a7be-e89c430c1c8e', '7c253064-0330-4ca7-a7be-e89c430c1c8e', 1, 'fc79559e-b79f-4bb2-91bb-9900f3b8a1bd', '2b2939a8-c713-49ba-bc8a-dd75d89caed5', 5, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('93a6a8ff-7d0c-4771-a144-16c0af28c9f2', '93a6a8ff-7d0c-4771-a144-16c0af28c9f2', 1, 'fc79559e-b79f-4bb2-91bb-9900f3b8a1bd', '7683f252-b75d-49c7-911d-a442b478da3b', 4, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('e82c97af-f51f-4249-bfb2-7b5cf7f88354', 'e82c97af-f51f-4249-bfb2-7b5cf7f88354', 1, 'fc79559e-b79f-4bb2-91bb-9900f3b8a1bd', 'd6225de2-91d6-4496-8427-3af1b802ae11', 5, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('2dd08be6-2981-42ae-bf47-1c88b3731028', '2dd08be6-2981-42ae-bf47-1c88b3731028', 1, 'fc79559e-b79f-4bb2-91bb-9900f3b8a1bd', '3c6e31c1-f86e-45ff-819f-f342cdf4b333', 4, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('5586f363-4234-44eb-809b-10466b54f54b', '5586f363-4234-44eb-809b-10466b54f54b', 1, '41b5b470-598b-4f93-b473-84b4d18f938b', '41453f7b-bff2-4e88-bd17-c399feb22cce', 4, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('3b3a9e48-c5af-45fd-8ab3-33eeab4676ae', '3b3a9e48-c5af-45fd-8ab3-33eeab4676ae', 1, 'cd7cb1a9-299f-49a1-bbf5-b05b00cb0f84', 'ed2d5a72-3ee8-46d2-9310-4606b2e77158', 3, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('62d5a2ed-a94a-4a6e-a96e-f758b8695317', '62d5a2ed-a94a-4a6e-a96e-f758b8695317', 1, '4fb721bf-6142-4236-8e66-6c8dba92bce2', 'd6bd60a0-1062-4ceb-be3a-5eb51576c5f2', 5, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('07fff197-8365-412d-b8f8-db0aa7547af1', '07fff197-8365-412d-b8f8-db0aa7547af1', 1, '4fb721bf-6142-4236-8e66-6c8dba92bce2', 'e97ec3f5-b2ca-47d4-b060-a264c1868572', 4, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('e5fcf9f3-f293-463a-bdd9-a71c1bd80652', 'e5fcf9f3-f293-463a-bdd9-a71c1bd80652', 1, 'b278325c-1509-4fd5-934c-59fe915b1de4', '58cfac2e-7a86-43c4-a58f-e0edfb4e185d', 5, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration'),
  ('acd4b90d-67b9-4c77-8595-0204c9abc7f6', 'acd4b90d-67b9-4c77-8595-0204c9abc7f6', 1, '561cd8c2-91e4-4ab0-b064-c5e5ec591abb', '5e941484-7851-470a-8331-657a917b42a7', 5, TRUE, current_setting('ashlar.seed_session_id')::uuid, current_setting('ashlar.seed_session_id')::uuid, 'migration');
