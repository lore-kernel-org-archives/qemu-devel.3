Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F38606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=EFp+yTfs;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=n6LtoDut
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbYsz-0004hy-7V; Thu, 10 Dec 2026 02:48:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xbYsr-0004gA-MX; Thu, 10 Dec 2026 02:48:12 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xbYso-0006rZ-24; Thu, 10 Dec 2026 02:48:09 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9NvY2b3357660; Wed, 9 Dec 2026 23:47:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=gdbJe3C3LsfSDRoFW2CiS86Bg3nvuAAdXAC1l4r3u
 tw=; b=EFp+yTfso/QZHN5iBqnc8J+A7e5+0UJgSdqeKmPk7QRK0Waz0RS06nK1F
 suJaE//jUuj3birx9LSFNK5xc2m7dLn87P2jgjoCNzxoyRehDzXTMkBrsPcmTCrn
 MPn8I+F86RbHy6jB76YH7jktBWtix4TgCYBKmWSPBgdKg8RXpWmAT0ztzuT54uIG
 r7lCv2rDeJNP7kmKBCe9ES9qVX76qJb/t0EdEtnJ1RiAepJGhHz8OgCr10KSR0fC
 M92R5FWVWv+LQMKoMHktOdEVAz28ZT1IVk8SkCPDXDtr2Y4vJX1SVi2xD44TCqMg
 l2bjTFO6i5xl63iSey5mLFjwzMA4Q==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023106.outbound.protection.outlook.com
 [40.107.201.106])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jf96p2g4y-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 23:47:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JWmFt8BfyWvAnIswxxZVZgLqrMBZn0g8VOpkgTkGSADO8qStCYuWLfRCPd4w3sGtdil+0Ff3Or+hW/N0iSJERi9IcIZnQda05/eRoVbZ9lErMA5Pwvxh3d4ZLogJcNFca/rXp7J1Kw8fynydIkVn4xX/K2UF8xaCeDUZ0gJG8Oozx/NWX6I5zzrL5xP+5OpZMt9NRoG2I8HTjdjQ9Vjc7Y98y83m2tdS9lWW7O5Vt+jmnkjapKjBspGqeQclqN732CY/4CifqfDpXoYrglgQW+GqeOrHyuwKp9tEWYOM/79yaqO3XoYeT0ueFVXiYvRScIkEoIocyXk+Rr8RGOLodg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gdbJe3C3LsfSDRoFW2CiS86Bg3nvuAAdXAC1l4r3utw=;
 b=M6CC2Yi7vf2Y66bwgdDnFJzB//MLrD57IC5aW23sfDl+856uOGb3sGDZ4zeRlM9LyTqfydqDeyK5MNTnP/vNC65mQhLGEOMBh4IZON+GE/nZVDJ9U9P3jTApLc6dkiA/sc2D/pklznM9CLjuHkTVN0HtJ9U2jfRMsN5F3wEEBS7AD4QiqTDr0bQRyPj77At8Q+PboarQweIaJUpErA9vWqZC5QY+9dIQzIc2fJxoOJaVupWIdz6pMb+f+I3G9q5asQO3GoOAhd8kHVL2YUC5Z0iDhVCU/2xpRJpR/Oksra43w5uylXpwJLYWgR9oarDY/ps4hceXvy4UcEh10gtSmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gdbJe3C3LsfSDRoFW2CiS86Bg3nvuAAdXAC1l4r3utw=;
 b=n6LtoDutcsmsEiBBxPZYDq8rLJ4FtEbxHhnFB99xhscHZA51WPLo0mm0fJTdHYTBW3X6GTFet3RyrHiqCyRbvYpbVdrp7ASljqn1J/sYhWPan5oibjNUX4Xj2DFylteXooTE13SfbJGyyF62JAFCX7xGV6jt0ohAgyPuOJhDqQbo+dlDT3UPFlYhMVt2Wc9Pqn8xPALqf76jKKiz3l8GxgbssqB7AoPwaRO8ewzbdV/HkTji4cdbPxqlR2++9QqhJdb0V/AuycXj2UI6x1AwgnGQwPVfC6YuGtdGt0QlHKxSgUkoLwY5VkC0kYTAdPkPmdvh7MooBpQjJ6QTmu8ELA==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM3PR02MB10294.namprd02.prod.outlook.com (2603:10b6:0:47::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 07:47:55 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:47:54 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: Markus Armbruster <armbru@pond.sub.org>
CC: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "qemu-arm@nongnu.org"
 <qemu-arm@nongnu.org>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 "eric.auger@redhat.com" <eric.auger@redhat.com>, "eric.auger.pro@gmail.com"
 <eric.auger.pro@gmail.com>, "richard.henderson@linaro.org"
 <richard.henderson@linaro.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "philmd@oss.qualcomm.com" <philmd@oss.qualcomm.com>, "eblake@redhat.com"
 <eblake@redhat.com>, "zhao1.liu@intel.com" <zhao1.liu@intel.com>,
 "cohuck@redhat.com" <cohuck@redhat.com>, "skolothumtho@nvidia.com"
 <skolothumtho@nvidia.com>, "mbawa@redhat.com" <mbawa@redhat.com>, Shaju
 Abraham <shaju.abraham@nutanix.com>, "jsnow@redhat.com" <jsnow@redhat.com>,
 "crosa@redhat.com" <crosa@redhat.com>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>
Subject: Re: [RFC PATCH v5 00/21] named CPU models on Arm64/KVM
Thread-Topic: [RFC PATCH v5 00/21] named CPU models on Arm64/KVM
Thread-Index: AQHdhypdNpYabg6jEki7PERfWdtWB7dV42y8gAADugA=
Date: Thu, 10 Dec 2026 07:47:54 +0000
Message-ID: <E88C69BC-EC1A-4567-876E-A4E865541FF4@nutanix.com>
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <87ld5xh9my.fsf@pond.sub.org>
In-Reply-To: <87ld5xh9my.fsf@pond.sub.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|DM3PR02MB10294:EE_
x-ms-office365-filtering-correlation-id: 5aefc3c9-fc7f-4526-fd4a-08df5691e683
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|7416014|376014|1800799024|22082099003|18002099003|38070700021|10067099003|261022105027099003|56012099006|261026121527099003|261026140227099003|261026135527099003|261026130827099003|261022113327099003|261021123027099003|261028144727099003|261021121427099003|261021130227099003|261022115727099003|261021135927099003|261022075727099003|261102123227099003|261021133027099003|261009223027099003|5023799004|4143699003|6133799003|4133799003;
x-microsoft-antispam-message-info: 7KuxdPNHVXWovSY4BwTZtO69iZhks28nkGa8nrasoxAgXonOADe8+/PZVNO37ZVrEcBLTwI/adEWc9qQK0BTgtkLwBae3KbtBKjwuOZnZ0lCUTa3GOpW/ZOZorgSuWXpBgJwUJ0aDZHISduC9FTRVO+YTjJjghLLjzme/JouHsVx7uAA0rJiEYS4TKztIzgUsC5MDfQhI1GzzHbDzzV4Wi1RrRISZZ98xxyDRVjsE9qaB9aCP89paxMZP9vYwLEpEtiEBpHl3x6uSAIckqAIIlyrh1BqT9moIqDVt4485XlmcyLQMyXb8o5rPsL/cF4syyr5anf0dRG85C35hwI1HudmZiBvDivzGJC2ULiLF88+49SYDJ59Kjv9ocf9uriG46BVfZjCp3Twv9Xrb3fyArYumfquiBvucU0OjNJfnxLxJO7jAlU6RrU+rd/gtFygM2cte1rjC0PdSY+MYmmeQ4yp/bLX8CCVTeuCb+HFKluEMtAbXGZohL6pRJHiRzkGlxv39cfwC6dwplQllAzlK+Rhd7BhXcgEtQiMxoZ0wytzySwOYq7nZkoEJnnP/EGlsMQntyHB96ct/GPxO9mKYeO8HYGC7+uoOydJvhz/7/xGaEQsxlOu4oE5CM+fMoqgZTEYp9KLobAn3FYQsj9sYW311PumlKjJPfc6BzUwzTc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(56012099006)(261026121527099003)(261026140227099003)(261026135527099003)(261026130827099003)(261022113327099003)(261021123027099003)(261028144727099003)(261021121427099003)(261021130227099003)(261022115727099003)(261021135927099003)(261022075727099003)(261102123227099003)(261021133027099003)(261009223027099003)(5023799004)(4143699003)(6133799003)(4133799003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OER3bkxzMnRYWDcyRHNUbWQwN3JJVDhOOXVZS1U0VG5ENXlTZGI0cFJXWE1D?=
 =?utf-8?B?c1B2cWhYSFp2U1RVNTBDaXp0SGllV0xDVFBqM2FhMCs3TFROOXprVXhwNzB4?=
 =?utf-8?B?N25ZSjZNaHhCZHBOZW4rRDlCN1A1dUd3UU4xdlVCVmhwTWo1azRQamNRTEs3?=
 =?utf-8?B?elZDRUphYkZQTEptcW5kYTBKUEwvWnhUZmpnMXNoQmJEaXhHNWZtcDdtMGYx?=
 =?utf-8?B?dDdYbnFVMmxlVWxBS1NOeThkSzZZZzZOQ05zcUhKQXdRUnhRRkZqejFETVRX?=
 =?utf-8?B?RytMNiszQy9KUk9pelB3NTZ3WmVHS2RDSzc0MUlSUkxPYm9Idms1NUxqOWdv?=
 =?utf-8?B?WGcwNHczMGpveG5TNnFoaE8zUFkrWFg0WmpTVUovcDcrbVc0N2hoRFpxWjha?=
 =?utf-8?B?OXhKdGV6bFNPVG8wM2hGaE8rbDFzRDhQdldGTDh0bW9GT3BWcURPTldMUkwv?=
 =?utf-8?B?MnBqZUVOMXhqektyMW9FencwMWVmWUREdWorczh5bTI5bENrTlp2anhrRGMv?=
 =?utf-8?B?bkEvZi9LRDYyc3FGdjJtVHdCSzdNM2pGZ2RvbkRkMHJJZi9OUzhhRFdJeE1C?=
 =?utf-8?B?OVZJMlEyWDhhYUpSSkhlWjFzUUFkUGZaU2t3ZlU2VFBCaEFqRThiVXZkYWdR?=
 =?utf-8?B?SGtBTlhXOThXam9IRWlKaUZiS3EzV0Z5NUFxOFJKTnlKajFzMmZjRUdqSkth?=
 =?utf-8?B?UnllZm5xZC9tQ0VmeDRqLytHMHh4bXlMRDIzR2NFQmIxMEZSRzN6bkFUdkZk?=
 =?utf-8?B?RjVWTHpMZ3o5ZXAzcmRVaWhXMTA1Qkxra29JbWtKK2M5UDFjYzM3U3dQRjkx?=
 =?utf-8?B?QzBleVdnN0JKMmxSUmp5cmFVbEVWMWMwOGROOTdrTzBCSHhBNjhGUXF6UGpi?=
 =?utf-8?B?UURwaGd3dGdJY1lmWFNGSVpoa1k5ZkRKbFhqWlNHakh5M2VHa0tGdU1yeTFO?=
 =?utf-8?B?ckZYaG10OExkaTZOY1NHVUMxL016cWxyZXpWejE3RlA1REF4dVhjdUU5UjBy?=
 =?utf-8?B?YjMvRHE0SHU1M1I1ZUhrRlY0M1ZtUWl3eHBIb2xSQkF1NERCUEI3QmxvR0xB?=
 =?utf-8?B?WDdVcEgydnh4ckNXNGFuV3ErLytIa1NRcG4zQWNXaG5vZVlzdjJNU2NCZHNp?=
 =?utf-8?B?MDJKV3NtQkt0dStkRzhKazBPaGlteDcvbzg3VjZTcFIwcVNLVzg3T25rS3lZ?=
 =?utf-8?B?c1c0NXVTdHFKa3ZtQnJLdVJxMC9MV05GTTBlWEVEUGQzRXhVTytxQVNuR0ky?=
 =?utf-8?B?dGVWYmJjcGpWVVlIektMVDhpMk5rOGtOdDh6czloaGRpSE9rTDB2S0ZOQTd4?=
 =?utf-8?B?QmYzaVZDNG9kSi9TRWdRSW9WUXl1Z1B1UEx6ampZc1huWUdwRml5L3V1Qy9y?=
 =?utf-8?B?WTNMRUdtNklmOE9UQ1NPYjBGbjlxWGp2dkdrU3dNS29Gbkg2M0puS2UrQkJP?=
 =?utf-8?B?bWt3OGlGMmtuNThYS3Z4TEY3eEFLL2l6TkFYWVNCZXUwK0dsVnBTcncxQ3FQ?=
 =?utf-8?B?MjlWWFdDNTVSYTVZeTEyQ1lIclVHYUZmbVVxbWpqU1cwS1hyMmVFR2JHZ08w?=
 =?utf-8?B?STh3TzlFek1ZTnVZSy9kZjBCY2szYXlzbDhmdCtybTFMWGhmQmR2SC96RnBo?=
 =?utf-8?B?QXNBd1ZsK2JMSDViM2crWEs4RDZ2RFBPZDdNWGo1VzBHUmpXQTUyMmxQeGRk?=
 =?utf-8?B?UjdhVk9tdlhQTlErVkF0NitSR2JaRnpObnJkSmRlOXZ4SkRPeEVacGc3b1dI?=
 =?utf-8?B?YmRmczhrZlpkUWtvVUtaN1VYMlVhalBKYS80cWJXWk5DamJZaWlHR3RJYytx?=
 =?utf-8?B?UWt4a3hVWG9WSzYxaGtwcnlGdk45elJuWXpZLy9JZ01Ka0tCRVMwWDdVQnpE?=
 =?utf-8?B?VEV4MldENW03V2xLcThvaDducVNvQnRyMDNXMDNoTi92Z2pnM0s5NlpuQ0g1?=
 =?utf-8?B?NHQ2K2pudmlRa0VhMDBlSTd0eEpMdkk5Wk5ZdHdDbk82UXdTWlpScWV6Qmdl?=
 =?utf-8?B?d2V6RVN1azhSUnpVNUNHbFZlU0drMzhodzF4VHVKL2M1VlVFRFpFdWJyRjJu?=
 =?utf-8?B?bkVIa0dSekZ1SXMxSGVYd3AySHM1U3pKRENZTVlXMWxFWFNQV2hTdkFpS3B0?=
 =?utf-8?B?SFl6QXFQajZqRGpob3BsSXR3dzNaUmRwSUZ5UWliVi9YeElXYUpKL1RGc1dN?=
 =?utf-8?B?SjlqaWVIam9qNUxjb29WN1hva1J4REwwZ1U1MmpCTHV1NENwNmRLNGN2THNt?=
 =?utf-8?B?UjlDNFozT0JOVFBWdUdZTmNaK0dZS0pML3dJeE5BOERQZTdaK1FWY1J4UzFz?=
 =?utf-8?B?TGJ5VnhmQ0VmeVFRdWt1Z2VMSWlFbGM4M2xYdG9RRytxRzlMNSsycGZjSmdn?=
 =?utf-8?Q?c9tf0GFcu1NTxd/E=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DCFD63AB233AEB4F9267FE913B1EDB05@namprd02.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: DrKxlQHvU4rIoq/VsypsQp8y5B5J4wNfWrR1AEtmSBU8P0eXWASc0Mk6E9mJ0zN2DWSSkwI5dpRxfQ+k5GwLNbD85/8WMEeamxjixiLXi9cMDvT4NhavWKhzwBHGP5R7MW/aQJzmUclGjFfACg1v4nqVcAXKc8JwkVzXisRyt6obOt3/FAxm24Vj98TiF+SRqj1csXd7SX9yQ8vu5Y6UW9tZGCyTngTD8AtUwD8ivUamivDkoGo8KfSMF5s/bkbNZnovgrSlo8YEPAoxWogWCrn68f+likWrj4W1Te10qGuEjHT25Em2QXXc91L9ZMiN4Oq1fbdw7dzDb0t7YM/tww==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5aefc3c9-fc7f-4526-fd4a-08df5691e683
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 07:47:54.7442 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TDkCjTMU/wzcpTemgEr3PyxtcM5QSIpprDaXCb+hrUq3AJzYQ/TXAH521RDUoUl4v1qF9/tlMqGcufYz2MWhhTi1LShRAO9ZVTPsstCARMA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR02MB10294
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMCBTYWx0ZWRfX0lBmxWIv2LBB
 OIVnW3hfB5migt2EZUpShmhIiXPpAUld2adI4zlLXC7abbstlK+TLgnmn6I5UhrDpR/ziMKVTsS
 NXICaaMJkXbAUIGJzdKb5xzBcj7WvQNnwJlLYF+pyH92XMaJPO/WI0asgxFtNX4fAjO64NSpIf7
 9WwrW7S0Xu6R96ZuORCkDgsGLcEsqONxopF5r1g/PNjZyFxUP5A2pszBD8yUcv2574opZpmpBJp
 vrz8eF0MKLGEoOBfUO5bNqIqlq0BVxuxd8AW9Qogf2s9muKUues6BDvFES9b0HucjCQEXEKK+5c
 RicouHjkD1etC3BK3B8yfcMC6R1TcM/goDrt4Qs17igHuhdDMsVyDNtnTiD07V2PW9OaPv7UtBb
 Ui7FYuxotdOzS4WKloX6zyGjd3RsNfFYKMx5DX4hBy2+7YkdrlT1COxbLh0tPFx6a3p4RyGsl7b
 PMcwDRWbpJHJjuCAReg==
X-Authority-Analysis: v=2.4 cv=fKOsTpae c=1 sm=1 tr=0 ts=6b1a592f cx=c_pps
 a=wV8XywpTpdN/D77wxJdELw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=NEAV23lmAAAA:8 a=ZiMIAIO6AAAA:8
 a=b1fKz2U5Fk6DeuTz6gYA:9 a=QEXdDO2ut3YA:10 a=KohFQSMcaiS2QNUyYz07:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMCBTYWx0ZWRfX4tiUlyyDe6O5
 D/iyv8WVmgimHiMqU78sdA0xnJDZOw92gcXk3w0f2+Wner+7+7M4t20I9D7jivfV/T2VH8sWvzj
 jih1IOvmwsGitiY5EDzG76onzHlzr+Q=
X-Proofpoint-ORIG-GUID: 9b_gLEapr2d0xVKfJ7XlbdrqxMxwx7YJ
X-Proofpoint-GUID: 9b_gLEapr2d0xVKfJ7XlbdrqxMxwx7YJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=khushit.shah@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gT24gMTAgRGVjIDIwMjYsIGF0IDE6MDTigK9QTSwgTWFya3VzIEFybWJydXN0ZXIgPGFy
bWJydUBwb25kLnN1Yi5vcmc+IHdyb3RlOg0KPiANCj4gIS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS18DQo+ICBDQVVUSU9O
OiBFeHRlcm5hbCBFbWFpbA0KPiANCj4gfC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0hDQo+IA0KPiBLaHVzaGl0IFNoYWgg
PGtodXNoaXQuc2hhaEBudXRhbml4LmNvbT4gd3JpdGVzOg0KPiANCj4+IEhpIEFsbCwNCj4+IA0K
Pj4gSGVyZSBpcyB2NSBvZiB0aGUgUkZDIGZvciBuYW1lZCBDUFUgbW9kZWxzIG9uIEFybTY0L0tW
TS4NCj4+IA0KPj4gQmFzZWQgb24gRXJpYyBBdWdlcidzIGN1c3RvbWl6YWJsZSBob3N0LW1vZGVs
IHNlcmllczoNCj4+IHYxMTogaHR0cHM6Ly91cmxkZWZlbnNlLnByb29mcG9pbnQuY29tL3YyL3Vy
bD91PWh0dHBzLTNBX19sb3JlLmtlcm5lbC5vcmdfcWVtdS0yRGRldmVsXzIwMjYxMjAzMTcxMDIw
LjI1OTQ2ODMtMkQxLTJEZXJpYy5hdWdlci00MHJlZGhhdC5jb21fJmQ9RHdJQkFnJmM9czg4M0dw
VUNPQ2hLT0hpb2NZdEdjZyZyPVBHV015aWduQTBOaURtVGx5UDd2T1RIb3pCd3NfVk44NnlyVm1T
TWtCcDAmbT0wbnBFMkNrNzJKNnlNZktWMHFoOXRIYlRrTGl6N3ktNjlFVENJZGlNcjNFWVVadlVm
N3I2UV9rN0VPQW5hUDF4JnM9cktvOVhEYld3TTlvNW4wS1pteW1TbTNMOFRwQkZHVXdUclpEaE9Z
a0VVZyZlPSANCj4+IA0KPj4gUHJldmlvdXMgdjQ6IGh0dHBzOi8vdXJsZGVmZW5zZS5wcm9vZnBv
aW50LmNvbS92Mi91cmw/dT1odHRwcy0zQV9fbG9yZS5rZXJuZWwub3JnX3FlbXUtMkRkZXZlbF8y
MDI2MDkyMTEyMzI0OS4xNzA4MDY3LTJEMS0yRGtodXNoaXQuc2hhaC00MG51dGFuaXguY29tXyZk
PUR3SUJBZyZjPXM4ODNHcFVDT0NoS09IaW9jWXRHY2cmcj1QR1dNeWlnbkEwTmlEbVRseVA3dk9U
SG96QndzX1ZOODZ5clZtU01rQnAwJm09MG5wRTJDazcySjZ5TWZLVjBxaDl0SGJUa0xpejd5LTY5
RVRDSWRpTXIzRVlVWnZVZjdyNlFfazdFT0FuYVAxeCZzPVhWdnVlTUIzY2NMNW9sVzlTcDNSNTFS
Vm0xZ19GSlVjSTNzS0FaN1BVR3cmZT0gDQo+PiANCj4+IGJyYW5jaDogaHR0cHM6Ly91cmxkZWZl
bnNlLnByb29mcG9pbnQuY29tL3YyL3VybD91PWh0dHBzLTNBX19naXRodWIuY29tX2todXNoaXQt
MkRzaGFoLTJEbnhfcWVtdV90cmVlX3JmYy0yRHY1JmQ9RHdJQkFnJmM9czg4M0dwVUNPQ2hLT0hp
b2NZdEdjZyZyPVBHV015aWduQTBOaURtVGx5UDd2T1RIb3pCd3NfVk44NnlyVm1TTWtCcDAmbT0w
bnBFMkNrNzJKNnlNZktWMHFoOXRIYlRrTGl6N3ktNjlFVENJZGlNcjNFWVVadlVmN3I2UV9rN0VP
QW5hUDF4JnM9TFlkSU40aGVLZXBLNmE0bnJTMmlMNTNaczNlcnZPckoyd0RKYjE5YnFkOCZlPSAN
Cj4+IA0KPj4gQmFja2dyb3VuZDoNCj4+ID09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0NCj4+IEN1cnJlbnRseSBRRU1VIG9ubHkgc3Vw
cG9ydHMgLWNwdSBob3N0L21heCBmb3IgS1ZNIG9uIEFybTY0LiBUaGlzIGJsb2Nrcw0KPj4gbGl2
ZSBtaWdyYXRpb24gb2YgVk1zIGJldHdlZW4gaG9zdHMgdGhhdCBkaWZmZXIgaW4gQ1BVIGZlYXR1
cmVzLg0KPj4gDQo+PiBUaGlzIFJGQyBwcm9wb3NlcyBoaWVyYXJjaGljYWwgbmFtZWQgbW9kZWxz
IGZvciBBcm02NCB1bmRlciBLVk0uIEEgbmFtZWQNCj4+IG1vZGVsIGlzIGEgc3RyaWN0IGNvbnRy
YWN0IG9mIHRoZSBDUFUgZmVhdHVyZXMgZXhwb3NlZCB0byB0aGUgZ3Vlc3QsIHNvDQo+PiB0aGUg
c2FtZSBtb2RlbCByZXNvbHZlcyB0byB0aGUgc2FtZSBndWVzdC12aXNpYmxlIElEIHJlZ2lzdGVy
cyBvbiBhbnkNCj4+IGNhcGFibGUgaG9zdC4gTW9kZWxzIGNhbiBiZSBjdXN0b21pemVkIGZ1cnRo
ZXIgYnkgb3ZlcnJpZGluZyBpbmRpdmlkdWFsDQo+PiBJRC1yZWdpc3RlciBmaWVsZHMgKGUuZy4g
U1lTUkVHX0lEX0FBNjRJU0FSMF9FTDFfU0hBMT0wKS4NCj4+IA0KPj4gT24gdG9wIG9mIHRoZSBt
b2RlbHMsIHRoaXMgc2VyaWVzIGFkZHMgdGhlIFFNUCBpbnRyb3NwZWN0aW9uIHN1cHBvcnQgb24N
Cj4+IEFybSB0aGF0IHRoZSBtYW5hZ2VtZW50IGxheWVyIGFscmVhZHkgZGVwZW5kcyBvbiBmb3Ig
eDg2Og0KPj4gYHF1ZXJ5LWNwdS1kZWZpbml0aW9uc2AgbGlzdHMgdGhlIG1vZGVscyBhIGhvc3Qg
Y2FuIHJ1biBhbmQgcmVwb3J0cw0KPj4gYmxvY2tlcnMgZm9yIHRoZSBvbmVzIGl0IGNhbm5vdCwg
YHF1ZXJ5LWNwdS1tb2RlbC1leHBhbnNpb25gIHJlc29sdmVzIGENCj4+IG1vZGVsIHRvIGl0cyBm
dWxsIHNldCBvZiBwcm9wZXJ0aWVzLCBhbmQgdGhlIG5ldyBgcXVlcnktY3B1LXByb3BzLWluZm9g
DQo+PiByZXBvcnRzIHRoZSB2YWx1ZXMgdGhlIGhvc3Qgc3VwcG9ydHMgZm9yIGVhY2ggcHJvcGVy
dHkuIFRoZSBhaW0gaXMgZmVhdHVyZQ0KPj4gcGFyaXR5IHdpdGggeDg2IHNvIGV4aXN0aW5nIHRv
b2xpbmcgY2FuIGNvbnN1bWUgQXJtIG5hbWVkIG1vZGVscyB3aXRoDQo+PiBsaXR0bGUgY2hhbmdl
Lg0KPj4gDQo+PiBUTDtEUiBleGFtcGxlczoNCj4+ID09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0NCj4+ICAjIEJvb3QgYSBuYW1lZCBt
b2RlbA0KPj4gIHFlbXUtc3lzdGVtLWFhcmNoNjQgLWNwdSBncmFjZS12MSAtbWFjaGluZSB2aXJ0
LGFjY2VsPWt2bSAuLi4NCj4gDQo+IHFlbXUtc3lzdGVtLWFhcmNoNjQ6IHVuYWJsZSB0byBmaW5k
IENQVSBtb2RlbCAnZ3JhY2UtdjEnDQo+IA0KPiBEbyBJIG5lZWQgYW4gQVJNIGJveCBmb3IgdGhp
cz8gIE9yIGFtIEkgZG9pbmcgc29tZXRoaW5nIHdyb25nPw0KPiANCj4gWy4uLl0NCg0KSGksDQoN
CkFzIG5hbWVkIENQVSBtb2RlbHMgYXJlIEtWTSBvbmx5IGZvciBub3csIHlvdSBuZWVkIGFuIEFS
TTY0ICsgS1ZNIGJveA0KdG8gdGVzdCBuYW1lZCBDUFUgbW9kZWxzL3FtcCBjYWxscy4gQW5kIE5l
b3ZlcnNlLXYyIC8gdjMgKG9yIEFybS12OS4wDQpjb21wYXRpYmxlIGlmIHlvdSBhcmUgaGFwcHkg
cGxheWluZyB3aXRoIHNvbWUgSUQgcmVncykgaGFyZHdhcmUgdG8gdGVzdA0KaGFwcHkgcGF0aHMu
DQoNCkkgaGF2ZSBvbmx5IGJlZW4gYWJsZSB0byB0ZXN0IHRoZSBzZXJpZXMgb24gTmVvdmVyc2Ut
djIvdjMgaGFyZHdhcmUsIGl0DQp3aWxsIGJlIG5pY2UgdG8gdGVzdCBpdCBvbiBvdGhlciBoYXJk
d2FyZS4NCg0KVGhhbmtzLA0KS2h1c2hpdA==

