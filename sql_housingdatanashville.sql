SELECT *
  FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]

  SELECT 
[SaleDate]
  FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]

    SELECT 
[SaleDate],
CONVERT (DATE , SaleDate )
  FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]

--Adding property Address with parcel ID as they are similar 

  SELECT 
  a. [ParcelID],
  b.[ParcelID],
  a.[PropertyAddress],
  b.[PropertyAddress],
  ISNULL (a.[PropertyAddress],b.[PropertyAddress])
   FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning] a JOIN [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning] b
   ON  a. [ParcelID] = b.[ParcelID]
   AND a. [UniqueID] <> b. [UniqueID]
   where  a.[PropertyAddress] IS NULL

   SELECT 
    a.[ParcelID],
    b.[ParcelID],
    a.[PropertyAddress],
    b.[PropertyAddress],
    ISNULL(a.[PropertyAddress], b.[PropertyAddress]) AS [MergedPropertyAddress]
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCle aning] a
JOIN [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning] b
    ON a.[ParcelID] = b.[ParcelID]
    AND a.[UniqueID] <> b.[UniqueID]
WHERE a.[PropertyAddress] IS NULL

Update a 
SET [PropertyAddress] = ISNULL(a.[PropertyAddress], b.[PropertyAddress]) 
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning] a
JOIN [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning] b
    ON a.[ParcelID] = b.[ParcelID]
    AND a.[UniqueID] <> b.[UniqueID]
WHERE a.[PropertyAddress] IS NULL


--BREAKING THE ADDRESS INTO INDIVIDUAL COLUMNS -SPLITING THEM INTO DIFFERENT COLUMNS 

SELECT  [PropertyAddress]
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]



SELECT 
SUBSTRING (PropertyAddress,1, CHARINDEX (', ' ,PropertyAddress)) AS ADDRESS
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]

SELECT 
SUBSTRING (PropertyAddress,1, CHARINDEX (', ' ,PropertyAddress)) AS ADDRESS,
 CHARINDEX (', ' ,PropertyAddress)
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]


SELECT 
SUBSTRING (PropertyAddress, 1, CHARINDEX (', ', PropertyAddress) -1 ) AS ADDRESS,
SUBSTRING (PropertyAddress,  CHARINDEX (', ', PropertyAddress)  +1 , LEN(PropertyAddress )) AS ADDRESS
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]


ALTER TABLE NashvilleHousingDataforDataCleaning
ADD  PropertySplitAddress Date;


SELECT [OwnerAddress]
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]

SELECT 
PARSENAME (REPLACE(OwnerAddress,',','.') ,1)
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]

SELECT 
PARSENAME (REPLACE(OwnerAddress,',','.') ,1),
PARSENAME (REPLACE(OwnerAddress,',','.') ,2),
PARSENAME (REPLACE(OwnerAddress,',','.') ,3)
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]

SELECT 
PARSENAME (REPLACE(OwnerAddress,',','.') ,3),
PARSENAME (REPLACE(OwnerAddress,',','.') ,2),
PARSENAME (REPLACE(OwnerAddress,',','.') ,1)
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]


ALTER TABLE [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
ADD OwnerSplitCity Nvarchar (200);
Update [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
SET OwnerSplitCity = PARSENAME (REPLACE(OwnerAddress,',','.') ,1)


ALTER TABLE [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
ADD OwnerSplitState Nvarchar (200);
Update [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
SET OwnerSplitState = PARSENAME (REPLACE(OwnerAddress,',','.') ,2)


ALTER TABLE [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
ADD OwnerSplitAddress Nvarchar (200);
Update [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
SET OwnerSplitAddress = PARSENAME (REPLACE(OwnerAddress,',','.') ,3)


select *
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]

-- changing Y and N to Yes and No in "SoldAsVacant " column
select * 
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]


SELECT [SoldAsVacant],
count (SoldAsVacant) 
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
Group by [SoldAsVacant]

SELECT distinct (SoldAsVacant) ,
count (SoldAsVacant) 
FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
Group by [SoldAsVacant]
order by 2 

Select [SoldAsVacant],
CASE WHEN [SoldAsVacant] = 'Y' THEN 'YES'
     WHEN [SoldAsVacant] ='N' THEN 'NO'
     ELSE SoldAsVacant
     END
     FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]

     update [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
     SET SoldAsVacant =CASE WHEN [SoldAsVacant] = 'Y' THEN 'YES'
     WHEN [SoldAsVacant] ='N' THEN 'NO'
     ELSE SoldAsVacant
     END

     --Removing Duplicates 

     WITH RowNumCTE AS (
     SELECT * ,
     ROW_NUMBER () OVER (
     PARTITION BY 
     ParcelID,
     PropertyAddress,
     SaleDate,
     SalePrice,
     LegalReference
     ORDER BY 
     UniqueID
        ) row_num
     FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
     )
     SELECT *
     FROM RowNumCTE
     WHERE ROW_NUM >1
     order by [PropertyAddress]
     -------------
     WITH RowNumCTE AS (
     SELECT * ,
     ROW_NUMBER () OVER (
     PARTITION BY 
     ParcelID,
     PropertyAddress,
     SaleDate,
     SalePrice,
     LegalReference
     ORDER BY 
     UniqueID
        ) row_num
     FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
     )
     DELETE
     FROM RowNumCTE
     WHERE ROW_NUM >1
   --  order by [PropertyAddress]
   ----------
    WITH RowNumCTE AS (
     SELECT * ,
     ROW_NUMBER () OVER (
     PARTITION BY 
     ParcelID,
     PropertyAddress,
     SaleDate,
     SalePrice,
     LegalReference
     ORDER BY 
     UniqueID
        ) row_num
     FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
     )
   SELECT *
     FROM RowNumCTE
     WHERE ROW_NUM >1
     order by [PropertyAddress]


     -----------------------
     --DELETING THE UNUSED COLUMNS 
     SELECT *
     FROM [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]

     ALTER TABLE [PortfolioProject].[dbo].[NashvilleHousingDataforDataCleaning]
     DROP COLUMN
    [OwnerAddress] ,
    [PropertyAddress],
    [TaxDistrict]