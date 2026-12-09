Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D975A606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=cCPW7N2/;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=X/muHM4c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbIR9-0004Eo-F5; Wed, 09 Dec 2026 09:14:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xbIR0-0004De-E3; Wed, 09 Dec 2026 09:14:18 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xbIQy-0001mK-3V; Wed, 09 Dec 2026 09:14:17 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9ARxQo169358; Wed, 9 Dec 2026 06:14:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=R8tMTtc9UKcBLtklNgGLAZ9R2+kjHiGLH6VPedBM+
 AI=; b=cCPW7N2/30MLSkJ5TjIUjr7k+ePpWmSxdJEYomMBMZl4wqRb4Vy+QQUvV
 UyXh7wT9LVM7/0no6HrYb9isfZXhb0nmfvlcpOWCZJp86cp59jtXPhob+9i+YN8b
 cyaCStcxqsNbg/6UA3Eb4saefPwsh0Zf9jOV9k+anNjOQUiC5zjAPOsQuLoWJHpK
 3vvIPWzEkjidOx2eMZCXqOlB1fhwFjTX46YJJ2HJd448k95SkQd+9NGX4rcTNx38
 35q16kGY5XkjmbiW4ObfmiEellfEu/ybD6pX3HtHhdYWGJvaoTQS+mz+6XtgLjDs
 uUkvJs5gX3s6eO4UdPQEpEZpRrp+g==
Received: from dm1pr04cu001.outbound.protection.outlook.com
 (mail-centralusazon11020084.outbound.protection.outlook.com [52.101.61.84])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jefnk3m5p-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 06:14:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Trx1UOIlQEhLVusfEKXU2tmfoff7bhkh4k7WWRuqAxZxAwBQbgXO6IXUnWV0d9sPX7+Cn7va1VykzUtapSJPjB5ilEJV/QUJ7Htdo4d8QRi5pu9q/a2aWnaG5HVm2WXZll9efMuTjKnWME78jpFs02ulDsFNui7Bh0CNjnZbp2bh6wswZs6vC5XxubGmeK69MkBvBRgq4hTylm3al+j02K4mdIRzKaaUXY8twAqrCRMN9gMdyrq4ts4dmSeyR7rCNY49X01xETh2n9a/It5slHx9FlCWWc8cOH487IENres9YpBws4JGc3MHHEGswOnJJfIlyXPx/MJ6ziKh4MYj3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R8tMTtc9UKcBLtklNgGLAZ9R2+kjHiGLH6VPedBM+AI=;
 b=HWuEFePFwKv9ugfpE3h7yB3teMBjpfnQmnyVSdtgUgKXXd0UsUKRZjSJCpPafIIi0MRjhkKP0CIDbAPA/8McHzVXD0Cb26KMke5GEDZeaBYw2URVeCmfeWiVXywP/0nGECgwcjgHSLcu/ZMoGm5ilijKWKFOo0i4ZLLa4hw+z83uWLnVrJx59f9LhkcHyv3jG15mGAk4u+htw7woIvuQMxxJZVtwBrdwD5tLOM5FGp+Q3yfYqZm1SQTIVzU80dc7xXhF/lZo6xcighAAxqY1ZUfWn/2zkFONW/KcPMWoXLMaWuRwe6dpLxYwer5seg6Jup/0PLhEPS9OF9AvGDciJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R8tMTtc9UKcBLtklNgGLAZ9R2+kjHiGLH6VPedBM+AI=;
 b=X/muHM4c6aufpJhRPBTtQ4hwGw//a7UecywYAY9cUH6sf74x2KU6JG7Tcl9qKPL+mgAQ3zNEIGVm0t5LWGYnfizS+R7wIlyE6Q10/BxFLsPjDWKrLF91NOMZurU+9evQy453NsG0CaQlnzBJSaQZUtBvnbltnuIF3jGO+A88YcgKA2Qj8BB1+n2KaIvw78arl2niV9/hiBMA3zVGavFnNG9tkdpjwmaoNwbj5FNDI2z2ELb818QYU7nbD6vrFUKCCLe7aFjiPOeVBIXZjx8eYJkGfH5N/CcBt0dY3Ftshi3NIGceT2jNmVywqwBdzWCtBkcZJYFuch6AnWHmCGp65g==
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by LV3PR02MB10716.namprd02.prod.outlook.com (2603:10b6:408:28d::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:14:03 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 14:14:03 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "qemu-arm@nongnu.org"
 <qemu-arm@nongnu.org>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 "eric.auger@redhat.com" <eric.auger@redhat.com>
CC: "eric.auger.pro@gmail.com" <eric.auger.pro@gmail.com>,
 "richard.henderson@linaro.org" <richard.henderson@linaro.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>, "philmd@oss.qualcomm.com"
 <philmd@oss.qualcomm.com>, "armbru@redhat.com" <armbru@redhat.com>,
 "eblake@redhat.com" <eblake@redhat.com>, "zhao1.liu@intel.com"
 <zhao1.liu@intel.com>, "cohuck@redhat.com" <cohuck@redhat.com>,
 "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>, "mbawa@redhat.com"
 <mbawa@redhat.com>, Shaju Abraham <shaju.abraham@nutanix.com>,
 "jsnow@redhat.com" <jsnow@redhat.com>,
 "crosa@redhat.com" <crosa@redhat.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>
Subject: Re: [RFC PATCH v5 00/21] named CPU models on Arm64/KVM
Thread-Topic: [RFC PATCH v5 00/21] named CPU models on Arm64/KVM
Thread-Index: AQHdhypdNpYabg6jEki7PERfWdtWB7dUwLEA
Date: Wed, 9 Dec 2026 14:14:03 +0000
Message-ID: <335D3F11-574F-40E2-9E66-C9587CB62C09@nutanix.com>
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR02MB7564:EE_|LV3PR02MB10716:EE_
x-ms-office365-filtering-correlation-id: cf3ef955-2fd4-4c4e-7ec5-08df55fead7d
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|7416014|10067099003|22082099003|18002099003|56012099006|261028144727099003|261026140227099003|261009223027099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: 6AWdUa/GBjuxF8eA7TswoX7vJVZc1y4fGgAgWcz178zP1mcFvFfSZI9nK0zjVYDww4qJ3K1az3K08NcabVPhfhhR/PVF7OhBFDpqpNCM70t4lnik9yUqYOPJVj48VBfH0cC95V+OjV5MR/G+/bmRuV6v8V5nfeTA0Ctwzwyl0P4mWcDLYlKGiTKDhakkCxt8b14NOMoYEDrC1RcjYrb1ORbzRt7sVYlintnX0AmeX1opmBSk0f2H+DIrdw6lAO3+iwYnU/50mLUFib4kq/bkWqheeVcC9cgPtz/sNKDIx8DRVhFmgKpl0OuOTcEJbUWsTBmoaJ11pPRTjb+nZxWm4GVWuR7uS/tNhI13imOm9OQgbGUAN2mIiuz4GyMG7AgypZOhnMk2Kjj9JXtWO/JEIsoxWgbqVt8i1qHv+52kv5/BnexgCQcF28SQ8wNs/Qh2DWd+d8Y3GBRwgY5aw1kJnAv8o9Yi470BZx9ECgkzrRWpHotEIjGw8x4Sz/yUBjBmAGnchtfDLtAiLtVyM+1nVo/stfhpGIOZr/4y+w/mz3O3vwTMrikhDvP7NtEGhq+urfQoZWa1ob0N1glC1HbWye0aJRb4BDj0CuR5uyuaGXpna33eFccgAWSnBKUE52GcBy9T1BIVgAvEd4V+/dJQ2OBUfy3GnLnpSebxNeRQVcthsTJLGqBqD4yefqpVWHIYoi67Jak+Wa42ArhWvC/GJeMujqukG7tGn827ZL+00w4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(10067099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(38070700021);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?hVmJ3oXk2TPXYysPN0uJKlWB7ubmVdK+P4FJ7dGDtwan4KG2rVM496ZxXlnC?=
 =?us-ascii?Q?5ouUxPeHxyTE0MssFuEb4WOJN0JFeOvJCR1OooR7diTT4Nw7XuLkH6Y0hEi0?=
 =?us-ascii?Q?LEonLM4JGFDnaii8zq3GFwLw8sIUkXEFnfbgbz/0kqgTODHw+a5Z7jFL7XW5?=
 =?us-ascii?Q?m5mHH847FyHySYz8Bme5fPzf/Babw8ncy7JHtkQg1ga/0G6yHwTXsrdqnQRY?=
 =?us-ascii?Q?1gc4327GfUwbOaZfmRLB0mtWxIYeJ0M7xPRRrsMngk16eKDuzzrsxQTV/SBm?=
 =?us-ascii?Q?pMjtJ926Ctbc/TPOV6RcsaeCTsgAgJ8tifRYPFN24IvSvDuxn84xGfKTVes/?=
 =?us-ascii?Q?2ganJuWEWDOPE2FEv2P8PxIn7t0AHXC0KQXkMW80HPNLlxdULf57Emj1Qh9z?=
 =?us-ascii?Q?qGMBVpvigJmEG83PFdtPtySn2xo80cHmrnlYceA1W0Qk8KPDPXDb9x9I3eEY?=
 =?us-ascii?Q?vPXLnyLzBMNoAWpU/dMO7lCXGFKI37h5q+uGowLSdEOl3EysO/jglBhbGewW?=
 =?us-ascii?Q?KLL+XfNcEITzJLQtmX1jrGtZVqKGMU/gsWMh8GI61oBg3zms98Q/cifHydtT?=
 =?us-ascii?Q?+8bl5xPzYdwOjHwXDH6vvOvvKszaQd9wl2nb++iCjqnCPAxYz5WEZyWE2fLa?=
 =?us-ascii?Q?x1i3/DR1hpUliN3PSxyzdORFTnBiUWxtMVtjEkelbokbm+sitXRhd+n3jnXV?=
 =?us-ascii?Q?oG9abvOulQ1/z4rtx5Glpj84utp1jGa6z+0Vfrv5iDFvVi2zQuNGsZqi0FYu?=
 =?us-ascii?Q?ObfofyNc+pvbdYomHptqI3XtXgbPsDFNP3+tbN7qkNdlRij4qaszf72H/x3P?=
 =?us-ascii?Q?WpU8Y28FADHOk+ErUIDt0bWC48fpsKlsnuMAJTxyV5S5R/pPWOQsX2fAKuFh?=
 =?us-ascii?Q?mTY3zUj1eeovoXMzat/Ph7yCPRW6GWST39QyE5CGW9cuhXT9wHqgSaZUkvMi?=
 =?us-ascii?Q?ZKXfLfZ/rLvGEhkqmbnJQOFhAJWfW1np56C+7DMn1Et/jHs+Rh4pCay2Xk7L?=
 =?us-ascii?Q?XDbTZFKSI6Kb1JLkbv0ZShvCEl5iLLpw2S55pRamwyzwzuG/7Vn2r1DwP0sH?=
 =?us-ascii?Q?WZ0mZyWj9kKHcUnDf/HduMFf0xfUkNeKHZ0VV3rjzr77zZ1vUwR3Yk+yxIMP?=
 =?us-ascii?Q?xhcVToHqzQjbyDoWd6mAOrGDxbJvhftWQiChWDB112OCXvF5pWVQHfdSUtqP?=
 =?us-ascii?Q?rQfGMhwhStB8E8z1xjoZ6qpCNizTJYgPhS5jXm3ZTuHgPi2pHpAr5gte7+Po?=
 =?us-ascii?Q?NcAmBd3kqcIkzmFuH4K+s47Mu2Ua4JW0SHjuUShyLaU+hBhHEGQ08AZqTlNH?=
 =?us-ascii?Q?eXYySFNmlNngJPBqyOKZq4lVV57UY8WtezDX+TGggdBdRG0xKdUGZqlBogqw?=
 =?us-ascii?Q?2aMn8Gf4hNfPxnV3VQJGoZ41/fSO3GkK6Md+Yc/auWzpHsTgqWkbPkI6RcpX?=
 =?us-ascii?Q?EMFH9OxDWMox7JjIe22rhxDw7uXsNeysNsi80yWRfyQPFv0JwzCtG1WKhcSE?=
 =?us-ascii?Q?HZupubPe2j7koJ/NwA9CJ5xzD8ZzNnlztwsN8ZW2CU5k/KTTOcrFF5uH7FNE?=
 =?us-ascii?Q?egKeAVBhgmOAYPLO/Nwgr4eWeSnsbLK63ttxG9R7ds6u273yem4e7BpPEDZ8?=
 =?us-ascii?Q?ClB09M5SZYIlBPmC/713l7DK8wuDk666Zm/p0YSB6OvKEg53UF0tMYgPqdsA?=
 =?us-ascii?Q?KXVmgOzU3HVyWdvI6d9NsXAusujlQHYPbDtzW/qooVP/LNbdLnV2EBCOAfd+?=
 =?us-ascii?Q?EvRoN4FdWRE4wQ5gnlXnrA8ohNyV4wY=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <3B664B28C7501D42B0B673C564D92E94@namprd02.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: L803wTjdG6fVs2+OfdLN3KyX5johfievq1VIFXtYYaQOL5LugigxopqKF2tDa03Q024UTMwIqnyxNvegnTCJ6HDy0/TZKizU4Jk17Z8VVEqTmgrn5YNLVRmu7qYyrYvNbAE6JXCXl1H+rqBWA7kYNYrPySH5RiQbopxYMl7X5Oik04ACBbXp0N7e3cVkbFcFnbQBip9OOwWXl7Hp0+gcbByzvKrDrw51Zz2YfCZvP1ZEWGrTt5d2PhrSjeEeTpydsQp7XX7hbFDjS8qC2FhcV/T2ZBiMKoSndawtnoO8X0C/Qrc9zuiKZm/bxFSVrQY95mQVbxTWLM7rLeYdSJJMkQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf3ef955-2fd4-4c4e-7ec5-08df55fead7d
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 14:14:03.0604 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NhralyaS8/8gCOG6CMT734Jk5b81xslgEHaQtNeZxN0nhyPeU2TiYa7O2x2ICOcdNjV6x5fMfUzFYOE4KBshEBGO1XzvyR06mcu1JrvR5so=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR02MB10716
X-Authority-Analysis: v=2.4 cv=YbkodARf c=1 sm=1 tr=0 ts=6b196231 cx=c_pps
 a=n/INy9n90Tzyn9GwErGIDg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22 a=NEAV23lmAAAA:8
 a=xUXW6OGq7RZ4xPzLlHkA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX+V7qBWF9zaPK
 dt30yQs9Ogy2gELaUVipMjvXD+eEXzGoNkRFZbSxbApWjWPHoYGv1tcmgLOXzYQgftAJmjfjF7E
 htamsbd1ZuL/t++/lp4Iof8g2BK+RwQeAJjZm0I89qaTbR9F0MlSPBlOaUhjRYPYF65Jce959Na
 AZEnfVeehkgg9RQDDxETRQiUbkpdiIiO4ucKQYRPzpGukMhs5OkYsd91uiB+bowh3epBv5rcAiS
 WSWPUbK9o9QY0IhOFOf1p+xstGXs2KrW6PsovFlXWdypDScS11H0zdAA+tLgSt4JJOoPJIP0Lds
 ppG3lpnR3ORkns4boEWfdY22h8GKp+gfLhz/t8THNKGhAY+ifrY1JB7FLcFeAFk9IOhEHZNOeVT
 fMOE+ElLTJjesdzcvnn5JIt13HXWXvOGKTJA0C621I+vJYyBxSUg33Yo9b3kanyfBHzaLPvjNrw
 G21Am8W6p/XhgdrLO0Q==
X-Proofpoint-GUID: TqBZAfoTtQm3uPj8C7wT0lda6G_GnIaI
X-Proofpoint-ORIG-GUID: TqBZAfoTtQm3uPj8C7wT0lda6G_GnIaI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX1p+WtIPy+mGu
 f068tRBsAdCwROeMr3Ad6VoeFcLflJ4LZooKyfVRAK+rwhGQunwd15rYbS7+j4M0VAlPbaKrc+Z
 zKzGh6egO9u8UfxRUf7/etrD1cimGjs=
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

>=20
> branch: https://github.com/khushit-shah-nx/qemu/tree/rfc-v5
Updated the branch with a fix for the build and linker failure
on x86.

Thanks,
Khushit

