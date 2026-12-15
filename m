Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863A4606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=VQ70L8yp;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=l3TJD8hM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdW3B-00044I-M7; Tue, 15 Dec 2026 12:10:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <william.roche@oracle.com>)
 id 1xdW2x-0003xN-NM
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 12:10:42 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <william.roche@oracle.com>)
 id 1xdW2u-00030k-RM
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 12:10:39 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFCxObb2175600; Tue, 15 Dec 2026 17:10:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2026-11-19; bh=EKb+T6GSpqgxy2ChxOiPTa0GsiSyrCnjDE7PtRsh8n4=; b=
 VQ70L8ypnEzCT2/whQ2WaHv4cF043hJPAPuO1LdgUI8SjlP1AnWr5J0aRfpEupTP
 W6l4teNyTZqwlSKUAT4Msqy7SpbbowEtJmNw0LHwKCaDhjxWUZIvUWL1OmQcQWVf
 KbwtHB76r5R5eYRqRrs8ogmX5tsp7CM+QzwtQNiBf8l80UiPcYlbBswnzX+5U9VP
 KSaWGSLaKGuK8zHWNHDWE2Yx9a4vc9w6k7PjgAoavaavH4sgmfubzC5TF4GYH+Q7
 RDSrRD9G16QLGETQ1c7KJR/zNB5cTmi3R2l+CrzuQwKbmui++1AgauEPM8YqOjdI
 SCqyUa7xHLtePLIOG/B3Nw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyh54c72-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
 Tue, 15 Dec 2026 17:10:16 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11)
 with ESMTP id 6BFGwo2J3473420; Tue, 15 Dec 2026 17:10:16 GMT
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11011046.outbound.protection.outlook.com
 [40.93.194.46])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4jk911j7g6-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
 Tue, 15 Dec 2026 17:10:16 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l/uQJT3cgS+rYi5ohmHox0geXuJzKd7HSVUqV63shK7mvOW1zAgt6PL8I031n9hYoeteXKgLr/cf17XbGKdCJPAfdde2a1jhx6irKLwVr/JFw/2OXcTorpI+Ea9vtgXOnKlBNFVliTt90FUZGIVUR6xwRWRA6jVT/vrfqSlHpq0hFZRgWkq5JYWYivZZVIWVNVMBfuwq+K/+A5gshdHKUd5bkRQNt3IjNn+0i3sLMGoW98d14mvMpesK+OBesL/Qmx7wQQHJR3OHQSqPgo8TR03x7XXoQZh/Ec0KlaUDP3lWPaIBpyTbUG8Wn5hpsh+y1ylmLIKTVealGW34ywiT0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EKb+T6GSpqgxy2ChxOiPTa0GsiSyrCnjDE7PtRsh8n4=;
 b=q+hWoMpcvHApxUFLVuNKEXbw7joBwNZR2ENPc1hfm451Xc3epwDWHl6LEbcP6UT9+WmojQb1V3QMfG4SiIo0QuQBPgENSfrXwn0Wlaic1Jd+oHNDtbai8KYRFosJkiNNrPll0fwOPtUR30ZRpr0E55KWHyf710Qs6owUnBpR46UWDc8j2qnkZqbiADWluQSvbf/Dsng8LB5178snuXPxvVy2uLdCa8eCQ+74YUpwaLdKchBh/HTm2XjGXhDNoy0ekkqEpoct4EFEl2O8CcRUVzjwLDBb8/Axy7HFvYWpKOeLhEZku5E6aorza4ACkUqZ1UbmYzSrhGpO3+tf2o6/DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EKb+T6GSpqgxy2ChxOiPTa0GsiSyrCnjDE7PtRsh8n4=;
 b=l3TJD8hMspXytjm8kQP/aJZroCePjriyiOAsUaldSiJhThqd3MRXQOUdilC451zTIj/lSsVJjDdATYko3nEDMGRl0WVh922Mshrlo6aS7zTw3WUgKqGzjA1sSxT6HLwQ7aKMKvbE0fbCdngPIOH8a8bpB3RCb058wHonMVNywOE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from CH3PR10MB7329.namprd10.prod.outlook.com (2603:10b6:610:12c::16)
 by CY5PR10MB6048.namprd10.prod.outlook.com (2603:10b6:930:3b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 17:10:12 +0000
Received: from CH3PR10MB7329.namprd10.prod.outlook.com
 ([fe80::c2a4:fdda:f0c2:6f71]) by CH3PR10MB7329.namprd10.prod.outlook.com
 ([fe80::c2a4:fdda:f0c2:6f71%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 17:10:12 +0000
Message-ID: <f84ce5df-918d-4c96-a12e-9dcdbf67c800@oracle.com>
Date: Tue, 15 Dec 2026 18:10:08 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding I/O
To: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "richard.henderson@linaro.org" <richard.henderson@linaro.org>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Cc: "david@redhat.com" <david@redhat.com>,
 "peterx@redhat.com" <peterx@redhat.com>,
 Eric Auger <eric.auger@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?=
 <clg@kaod.org>, "Michael S. Tsirkin" <mst@redhat.com>,
 Jason Wang <jasowangio@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@linaro.org>
References: <20261212215858.608765-1-william.roche@oracle.com>
 <856eef30-917e-4b75-8f76-f5871f2bc4de@oss.qualcomm.com>
 <DM6PR11MB4010E8AC96D9DBB1D9BD87FC925F2@DM6PR11MB4010.namprd11.prod.outlook.com>
From: William Roche <william.roche@oracle.com>
Content-Language: en-US
In-Reply-To: <DM6PR11MB4010E8AC96D9DBB1D9BD87FC925F2@DM6PR11MB4010.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA7P264CA0277.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:373::9) To CH3PR10MB7329.namprd10.prod.outlook.com
 (2603:10b6:610:12c::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR10MB7329:EE_|CY5PR10MB6048:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d5dae09-d529-476f-7b4b-08df5ace47bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|23010399003|366016|22082099003|18002099003|261028144727099003|10067099003|261009223027099003|261022105027099003|261022115727099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|6133799003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: 3vBb7mRbk/c8WjNb30ljjYjct6KcHh/4T+tALsI6Ub7PvRfT4RjcH3rNCFXcDFgULjAGf+tVLVPDh7gg2gle4vqQJv/YR6wpMlpaQXqtvAbzQ6LC5ZNHWdjp4xFC/oAa3evOVmw13Uy1OfTMEoYMEKGztuuFSNqqiufcUIGJdxqdTGjx0e1cHbzFoYoOLwzt9/c1gqxU51BlK6WFE9UIew3H2PHI598swdvJb4oO/+8vhqXmumF2Z4LSjLWAwnWfPPgWcA5qp7ZpwvdGCmh3SwLMYEv60jvkVg7GTSVWMi+Sux5m9HMIiQm6I0QbXwjpfNohMxDp+vRU3xtpNQlIlabZlWw2g+4jJ88VkBFmgBkLJLcAkyZVQm4U8ioEj4aucukEegxLCtmI2y0aTzajCPcmbsDWDPeF+A9u8FkzoiXwYZQLhsbm5MylBvE3ty/ia8sTC8D5l8WPK/2+jURIoNbXaoMCv/jidc6dt5Z+sRlvm+UHqS79Opqv+QyhP0HLHL55wuVB15Acat7yaMAnipj/ffaU1Dk4aW9UxTI0lkHD9LEIE9KlI4ViSqYIMQOvSPVeoAwTV4ZWWRbHPWmpQUf7JRrS+nTYLzD/o/1kkdK2EQSTqI99H8qw0FkMhZkR
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB7329.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(261028144727099003)(10067099003)(261009223027099003)(261022105027099003)(261022115727099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b0hnVVI4dHRwSUoyTUxtWkFEYmxmbFIvWDlVOEh5QlZ0UURDSVpHV3M5T3BI?=
 =?utf-8?B?OEl4aXBaVERma0hNQ0dCN091bnJxODZEYTRkL3FaTjZkVjRKbUI5TTQrd1NW?=
 =?utf-8?B?US8reWFmTGJIMzI5UHFPeTNrWWkxMmI1YU5RUmQ2ZHhkUUtsRG1yODcrb3Jz?=
 =?utf-8?B?M0I0OTFsdTZtOXRZbG1DTUdZYTBlM0lJMmZrS3ZOWmVRbmZqSzFaMk1SY2gw?=
 =?utf-8?B?THJGeEE3QU5vbkFSWXR3WERneUdkLzhEQjJnVGsrZk1KVVF1MWcwQmp1Slg2?=
 =?utf-8?B?bVJ3bERaVkxwZ25ONERNYTVFZ2ZUVkM2TnV0UWE4YVd1MTRTN3plcmV3Tzgx?=
 =?utf-8?B?WnlveUx5aC94VGl2SnB0bWlYZk9uL0s4UVRMQUdLSDRxekp5cDlOMlBWR1B4?=
 =?utf-8?B?L0JVaXNQZ2lqSlBIRGJFUDZ3REp3bHZqVWhsc1BnQ05oS04rZGpxL2VWTHU2?=
 =?utf-8?B?d2pHZ29rU3VaeFpyV0MwT3VVc0czUVk0b3VYaVM3ZUwxYkczbU1RTWxXWThw?=
 =?utf-8?B?UDRkSlE4cFd6VGh5aVRaWER6bVBNTXVqZU9ndnRvVFZDY3lkNXNva0pwYWNz?=
 =?utf-8?B?c3RRUmlKYS9ZbXBnQU1sdDFQZWJxbjNxYU5hOWs3a1BBYnJybW9jZDcyV0Fr?=
 =?utf-8?B?K0lJRHRqTXg2c09YcmVXSjN0S1lLZTNPZFhNQ3llQWFvdnoxdjVkdXRUNTJl?=
 =?utf-8?B?ZmdyeGswRDFBOHFIZzhPTy9QYkRZMEpaZU5IVWlnejJ4MHVqVE5jQWhCOGI4?=
 =?utf-8?B?c3FWekFuNXJwRFNuY1Z5SCttTzIraVM1d0ZIbGhBRnpMbk04S2szYkYzWmgv?=
 =?utf-8?B?K3RnM1U3Y3BUeXl0bURHQlVMQUhyQytEa2tGN2o2YnJlSGlTSndBbkc4NHZz?=
 =?utf-8?B?dTkyS2ZsbGNxUm52KzhEVG03eUQ3QkFObzUwVVRuYWcrTWZkZkxnS21NNzUy?=
 =?utf-8?B?Q0liSEs4d1B5OFNnS0RoZ3JWQXlCT0wxMVo4OG9ySmpvWHloVlZObHRVZklx?=
 =?utf-8?B?bU9jZUdLeHZpK2JwbFQyWTM1V244VEc1ZVg1T3JZM1l2Q3BRY1ltcmhYYXps?=
 =?utf-8?B?RVZZQzRINkoyNmVMVDFWYkVERWNGZ0picjViSU00aWRLSzdyeEY5Y0xKWVVD?=
 =?utf-8?B?aG9CbnJnUTQxcy84R0Fib2FvUWVXbFUvKzRZZDV2cU1LcWxyQkZxTWYzeG5Z?=
 =?utf-8?B?b1BsdmJxNXdxQWhhMWx4MXppUWJDMG9mL2JEd3JHNTI5b2xDWGlYenprUUVX?=
 =?utf-8?B?RTd2d2I5YytzMCtaazMvRkNrZG9RUk1GQjBlZ3M2N1BQOUhTb3FRbzExU3ds?=
 =?utf-8?B?Ni9OM2s4aDk4SDkrMC85V2ltM3Z4OE84OE1naW9Dd1hCV1M3REdPWFZJM3pj?=
 =?utf-8?B?bmFoMEtTamUxdHhKbFZUSS9ZNjBmTnFSd0dNR3M1RGt1R21NVVY4VkQzZzJ4?=
 =?utf-8?B?ckppSlFUVTgrYlRTUk5wUVJ3SkpzWEFwdy9oWndNQ1I3NEY2R3dudkJpdW8r?=
 =?utf-8?B?b1dEK2crUmtlRC9qWmlBNGdCNStlZTdocVFDKzgyTUJMR29BVmljN2g2TVRS?=
 =?utf-8?B?aEFnbFVGQmRGNndzS1FoYUs2V2hlZVd3U3ZBazh0UmtDZXg1SSs3YzJhMFRW?=
 =?utf-8?B?VWM2Y3pDMEJkNUkvaFhNVU9LMTNuMm1vMVRtbzEzU1RFZkNka3hZcTdvaVRp?=
 =?utf-8?B?THcyOU9wQ056S1Nmd0ZGQkErRlFiVW5VR2xIeWxZWXRQNHRsc2IzM3NlTEZz?=
 =?utf-8?B?V3hKVWQ3cUVib2VxcmxLWStqWGVYWVJmSTJNVXd0bWl4cjJja3d2YmJrYnJ0?=
 =?utf-8?B?STB1cCtZV1o1WFVqaFhwckh5czJydWY4UHdYd016azlYcTNOTTBTdVpiUnls?=
 =?utf-8?B?S2pVdm9GOE9idG1FbUtYUWxTTXJtdjNQRlRHYkswQVJGaEV3OERIbW5Ma2tX?=
 =?utf-8?B?ODJDWExvQXppM094ZEc0RTBVZjZHaDV1YlV5eThXbkViNjRIbkFBUnFlNW5M?=
 =?utf-8?B?ZGxLK0VabFZyS3pRaGN6ZTVqNWlUbXV4Q3lrM3BkN1ViaFJ3eWdobVZIQ3pC?=
 =?utf-8?B?ZmRyZW5URHkzYzRxVkVqNkJvMHZnTlZEcEdtZlIxbjJ5S1ZRa0VHWkVDemtU?=
 =?utf-8?B?TjFFalhGdkQ3dEJpNzNQRzFnNm9TOTJzb29CTWxvVHM2cklqdjlVUzdjWHVV?=
 =?utf-8?B?NTBCemZSTSsyWHNXc2lCZmtHM3JSVVM4ZVlQN1JsTVVNRzNleVhnTVpScTZM?=
 =?utf-8?B?OHlHVENKN1ZBSGkxOU1ROGtsdUpycWRTUWw5djY5K2swOHNiVzMwU0dPM3VX?=
 =?utf-8?B?WkM3WjhES2tKMlJ3c3ppOUxqYnFiVE9CczhFdVhJYWhmNllpUmgvdz09?=
X-Exchange-RoutingPolicyChecked: h5EDvu+x1gxavB/Ez6XmnAz3haszJwjhwEC6SWmqQgxgRU1p7ht/FeqA+6BHpbxK8r6sgMHeoa9ozKCKZVk64uwfT/LYQCvdrlZAPYZXy+TrU6vNVnRgy5GptfjxoslpIkSKeU+QqBAe5XEoPMfU0R1lEuRNKnK7UiwGv+mw4HtzmC7ef5OdtJSNz872+xzpBpnA30hCKutUqNQfc01em+RclXvUbc9Z3Rsnd4q49nxBfqk8kScADQb1orEqDUFawa5jEe0rObqj7K4nHGhzgLfHtPAs1mNO92oa8oLp7nb34+xTWShj+VRpvn/IVcA+0iS/NPUt+UPCTAfPEM6gOg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: gSEA7bQkKFseMZy3fLyMIaVt1H1yIhD9n6+kIIbPSQpO/3vN3XIZZXoykKLibLrXwRGxFp4uReUOl53GYZEdPCgFfs/zkCLBdCJ7boKb61DwlsjtWzgEI5SeWA5HO9hfdG/1kXdDgzbFy8BN76jrNUuhmj/d9zlN+KUaNQMtVqekqBjktPhSCe4XCp++2+/fagmpetZksXGa7aO9EO36LysDcAsWtVoa5yW9bpDT7PzZlyrgNEk7ANs3Rc2yBR86oATdSByFD7g9rdG5VdvRLqqCequtfQkCZYiyCY85MAWrFCh8UX1y9eIPxhNRh2FpdOwQbZpXOb6fDxkFYbrlV5hzjG1DHILaugtYlnmUymiwYVWofIO/Rn/iPGeymjUhd+JEhdFak2ZJxnr/D/ndJezljSVXnOEa4NEd3mGdnrm7dfaaVEyVlJePfCBGEHpCO3AMkU1C6QqEL86w2/mA2RgUrdTBM5cxsgB6oDDLQxY/Ei7hpDxeuCLMkdukBKuwVKfFnqGBa14TYRgYG4FTDwuYxxeTlHM3gKeoTDNgtjTe3A9J4Axu/BlZFr8uar4W0MzeN9Ja4WGvgX+QJe5h/h8BPRjc+0VTiJfcNiD9sVY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d5dae09-d529-476f-7b4b-08df5ace47bd
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB7329.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:10:12.5499 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2nsgdeXswKnrN4fP/CFVWrK0vLtzMBwUoeRdcmfBzecnNLGMBL8l/tDMeomyOeB4BFGhirI7YkoDZJGXAdi09lIwwU7VJP+0TUW6A3OhV6Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6048
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 phishscore=0 malwarescore=0 mlxlogscore=999 spamscore=0 lowpriorityscore=0
 mlxscore=0 suspectscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
X-Proofpoint-GUID: bBO2Mb5gAfZyqKdnnEo2rdUJkz_XHAGg
X-Authority-Analysis: v=2.4 cv=RMsmjIi+ c=1 sm=1 tr=0 ts=6b217478 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=EIcjfB9IiI4px24ztqRk:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=yPCof4ZbAAAA:8 a=20KFwNOVAAAA:8 a=Gq5a02R06grA3pAPkqMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX0SDih0NedUmP
 N9rFVkARZDxzOeyONm0oSi+W782kCfylRaYtcvC21sz6qY/ldfxl6Ku2z2rfN9b5jt0Ms0iMsnN
 UApGvju4VnTk8y7lO5mNroCHCr7exj9DyKyoZ/8+4dr9Ey7WhbXE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX/2OmT2jLtVTX
 BV7ScPjT7xFq52PzyFct912lchZoIifhpa/krirVf42nemhva0/cSANvyQGMytQagFl5/N7c1Jk
 ew9xrOCol0eiMuIJcbNS2ORkUammmWjQk2C6OtRLAhi22h0eKX7GkWTnJaGystUpSA1aaGTaRVY
 q+ibCWxlhcRbjPCep6IjefF/c2s5cpTnvpTYGoDDY9C/h3FvszzVvJn8pceSz6MLRAfqfxVM8VA
 hKBPaw+I/xTdnud/yZdTnedlfGieZ0zQb0HnGO79TV/+nabdwgI0R791zfgoUXiyHSbMaV5dMVA
 Y12Rt0XZ2bhfJ1gS5BQnVHNTA3Pd7WR3ec91CsoMyk17fQSbpuG8C0ye5+IG97oc/xgUPXrtkPi
 9DbjdLctr2hNPrrL8lFWNxhXOLpzrw==
X-Proofpoint-ORIG-GUID: bBO2Mb5gAfZyqKdnnEo2rdUJkz_XHAGg
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=william.roche@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you very much Duan and Philippe for looking at my description of 
the problem.

On 12/15/26 09:05, Duan, Zhenzhong wrote:
>>From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>>Subject: Re: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding
>>I/O
>>
>>Hi William,
>>
>>On 12/12/26 22:58, âWilliam Roche wrote:
>>> From: William Roche <william.roche@oracle.com>
>>>
>>> Hello,
>>>
>>> I think I have identified a possible corruption bug on the VM reset
>>> phase when the VM has a poisoned memory page, and I would like to have
>>> your feedback about it:
>>>
>>> When the VM memory is impacted by a hardware memory error, Qemu tracks
>>> the poison locations, and is able to replace them with a clean memory
>>> page on "VM reset". In other words, if the VM is rebooted, the
>>> poisoned locations are replaced with new pages, calling
>>> kvm_unpoison_all(), so that the VM can run with its full capacity
>>> after the reboot.
>>>
>>> The sequence is currently:
>>>   main_loop_should_exit()
>>>      pause_all_vcpus()
>>>      qemu_system_reset(reason)
>>>          pc_machine_reset()
>>>              qemu_devices_reset(reason)
>>>                  kvm_unpoison_all()
>>>                      qemu_ram_remap() for each poison entry
>>> 				[Discards/replaces the affected memory]
>>>                  resettable_cold_reset_fn(sysbus)
>>>                      device-tree reset traversal
>>>                          virtio_pci_reset()
>>>                              virtio_bus_reset()
>>>                                  virtio_reset()
>>>                                      virtio_set_status(vdev, 0)
>>> 					[backend stop]
>>>
>>> For vhost-scsi, that backend stop path is:
>>>    vhost_scsi_set_status()
>>>          vhost_scsi_stop()
>>>              vhost_scsi_clear_endpoint()
>>>                  VHOST_SCSI_CLEAR_ENDPOINT ioctl
>>> 			[Kernel disconnects the endpoint
>>> 			 and drains outstanding I/O]
>>>              vhost_scsi_common_stop()
>>>                  vhost_dev_stop()
>>>
>>> For kernel vhost-net backed by TAP, it is:
>>>    virtio_net_set_status()
>>>          virtio_net_vhost_status()
>>>              vhost_net_stop()
>>>                  vhost_net_stop_one() for each queue pair
>>>                      vhost_net_set_backend(fd = -1) for each queue
>>>                          VHOST_NET_SET_BACKEND ioctl
>>> 				[Kernel detaches and synchronizes
>>> 				 backend I/O]
>>>                      vhost_dev_stop()
>>>
>>> As we can see, Qemu starts to pause all vcpus, so that the system is
>>> "suspended" while we replace the memory.
>>> But Some IO subsystems can continue to perform IOs even when the vCPUs
>>> are suspended.
>>> This would be the case for example with vhost_scsi and vhost_net or
>>> VFIO.
>>>
>>> But we can notice an ordering issue: the devices reset callback is
>>> executed ater the kvm_unpoison_all() call.
>>
>>I haven't looked at the patch, but this description reminded me a similar
>>issue Eric fixed wrt reset ordering rules in general:
>>https://lore.kernel.org/qemu-devel/20250218182737.76722-6-
>>eric.auger@redhat.com/
>>Committed as e39e3f8b8dea (with symptoms description). It seems a related
>>precedent. Widening Cc list to developers involved with Eric series.
>>
>>> A pending IO operation, referencing a memory area could still be
>>> performed after the poisoned memory is fixed/replaced/remapped.
>>> So imagine the case where this pending IO would take data from the
>>> poisoned page location:
>>> 	- Before the remapping, this IO would fail (the failure
>>> 	  condition depends on the hardware/software stack used),
>>> 	- but after the remapping, the IO could be reading data from the
>>> 	  clean page replacing the poisoned one.
>>> 	  Getting its data from a valid blank page,
>>> 	  and leading to an IO corruption !
>>
>>Note while looking at RAMBlockNotifier ("system/ramlist.h"), no callback
>>for remap exist so we can not notify it... Can it be an issue with VFIO
>>IOMMU after a reset/remap, CPU would use a new page but DMA still access
>>the poisoned one?
> 
> I think this is not worse, at least we don't lead to IO corruption with
> VFIO. But yes, we do stick with the poisoned page in VFIO.


VFIO avoids the corruption on poisoned page, but the situation you 
describe looks a lot like a separate bug:
If the backing page changes while that DMA mapping survives, CPU
accesses can reach the replacement page while the device’s IOVA still
targets the old page...
In other words, after a memory error (that led to a VM crash, for 
example), the VFIO device memory access may be inconsistent after the 
reboot.   Isn't it ?


>>> Note that I haven't been able to create a test case showing a
>>> corruption with this possible race condition.
>>>
>>>
>>> The reset callback of a device stops, drains and reinitializes the
>>> device.
>>>
>>> So I'm suggesting to force a drain and flush of the block I/Os before
>>> the page remapping only in the case where a poisoned page needs to be
>>> replaced. And the reinitialization, loader and ROM restoration
>>> continue to be performed after the memory replacement.
> 
> kvm_unpoison_all() is called in 'hold' phase, not clear if it's possible
> to move outstanding DMA cancelling of those devices to 'enter' phase,
> just like we moving vIOMMU reset to 'exit' phase. Not all devices need
> to be moved, only those which can do DMA in parallel with reset.

As far as I understand it, a guest vIOMMU can change the situation, and 
a reset or subsequent guest reconfiguration could cause real DMA unmap 
and map operations for a memory range. A fresh map could pin the 
replacement backing, if the replacement has already been done.  But does 
it already work that way ?

I found the corruption problem with vhost_scsi and vhost_net where the 
VFIO DMA associated pinned page issue described above is not the same. 
Here the CPUs see the appropriate pages for both VM access from the vCPU 
and the virtio device. (So the inconsistency doesn't exist)

But the difficulty is still the same for VFIO and vhost_scsi or 
vhost_net: We have to drain and flush the pending I/Os, (quiece DMA, DMA 
mapping removal) before the memory replacement, and we have to reset the 
devices *after* the replacement, with their possible memory 
initialization, pining of the NEW memory, new mapping installation, and 
finally DMA is allowed again.
  . A preparation step before the memory replacement,
  . and a new initialization after the memory replacement.


You are suggesting to create a DMA cancelling into the 'enter' phase, so 
I guess that this step would be a drain/flush/cancel of the pending 
I/Os, then a DMA quiece, DMA mapping removal before the current 
kvm_unpoison_all() call in 'hold' phase.

Unfortunately, QEMU has no single drain, flush, or cancel operation for 
an arbitrary set of devices.
And I don't think that we have a new mapping installation step available 
in the code. So we would have to implement all the following new steps:

  1. drain/flush/cancel of the pending I/Os
  2. DMA quiece, DMA mapping removal
  3. new mapping installation, re-allowing DMA

1 and 2 in 'enter' phase before kvm_unpoison_all() call in 'hold' phase.
3. after kvm_unpoison_all() call and before device reset in 'exit' phase.
And all of this, only if a memory page had to be replaced.

Is it what needs to be done ?

I can see 3 possibilities to fix that:

A. maybe a simple method would be a adding a call to vm_stop() that will 
do the blk_drain and flush, transition all devices to STOP, at the 
beginning of the existing kvm_unpoison_all(), before the memory 
remapping (like I'm suggesting in the proposed commit).
Of course there is still the unpin/unmap and remap steps that are 
needed: unpin/unmap between the vm_stop() and memory remapping, and DMA 
remapping right after the remap (still in the kvm_unpoison_all() function).


B. On the other hand, a very quick (and inelegant) possibility is to 
*exit QEMU* in case of a memory remap is needed on VM reset (after an 
handled poisoning) *and*  VFIO or vhost is used.


C. Or do you prefer that a set of functions (different from the 
vm_stop() mechanism) is created of each missing steps ? Maybe a hook 
attached to each devices (so that it can take into account its specific 
possibilities).
But this looks like a lot more work. Am I wrong on this ?


Please let me know what direction I should adopt to fix both of these 
problems:
	- our possible I/O corruption for vhost virtio
	- our DMA unpin,unmap,remap needs for VFIO

Thanks in advance for your guidance.
William.


>>> The attached Patch forces a vm_stop before the memory remap, takes
>>> note of it, and calls vm_prepare_start(false) to trigger the VM
>>> state-change and prepare the VM to resume with resume_all_vcpus()
>>> (only if vm_stop was used).
>>>
>>> Could you please let me know what you think about this possible tiny
>>> race condition and more importantly if my fixing approach is correct ?
>>>
>>> If not, would you suggest another way to protect I/Os from poisoned
>>> memory reset on reboot ?
>>>
>>> Thanks in advance for your feedback.
>>> William.
> 

