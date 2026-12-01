Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DB9606A32C
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X1O59QhM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYIIh-0000eI-9A; Tue, 01 Dec 2026 02:29:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xYIIf-0000e6-MG; Tue, 01 Dec 2026 02:29:17 -0500
Received: from mgamail.intel.com ([192.198.163.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhenzhong.duan@intel.com>)
 id 1xYIId-00053b-8e; Tue, 01 Dec 2026 02:29:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796110155; x=1827646155;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=7zNBllJ57TqJECrUWulZSwdc+NFEb71Cz6NY37u5OKU=;
 b=X1O59QhMhOCuxx1wqFTI+EZUUXoEp+ds5U37Ex9O1uwmx12BeMaot0eD
 PpoFo+Pi6YhYqC31rkua54+50fQHyn2VCo0QNdC2HsPRcCV/qxJQSwZ23
 6Dj7+hwALfnnF1ekdB3ckNFqNhQfDguA28ncgWPR2s+6lwUss2pjzkwda
 T9KqsCt5sMmRYjlrzndpxj8TiSD7t0kJpMM1Xvez1IHQqNYTcrzYth76e
 zFdhppZTyetY2NhGtbjVvF6DftcUTM130u8EKS8FBOhwo3fBYwxtbYR77
 Q4FVbs1IYaLEAEeLKGN3R8M8cRFXT9n1NzxeUgpdh0aZ3ad2vgCPMR7A0 w==;
X-CSE-ConnectionGUID: KJdz+kZsTEWx2PxfL5BcZw==
X-CSE-MsgGUID: HuqJK4YKQ5aU/+8RHxCYJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4934794"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4934794"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 23:29:10 -0800
X-CSE-ConnectionGUID: 5F9KkvWfSmOzyJ5qs9jJ+Q==
X-CSE-MsgGUID: HWZNTVX1Qb+Lk2auQORvCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13009527"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 23:29:08 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 23:29:08 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 23:29:08 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.48) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 23:29:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hZuzSrTSjyMDqGyctrWmfDQC72Ghim8VMLsfkF6Zn26bBpdfDplqdqvchAS9TdRwhJgtRkBYo3Lx9CFhO5y9zvMON7IwIXCh39XKI5OckyM6oa9ocGgk4H1Dyx3e1wYUrv2/JcWoDO6ofhx/rm30HmG85kyPyP6xWyRMOink2rG5hWnf8OBq5LSZ8j0tZtU7EiKS99rrXucYMyOJtDbkkvE+vKh7SEKupDXUySCEkzh2iRIRu1M8RHyizNG3VZ4ks/QmTniKIZL81gjwyMNhRom7Ry6sE1SzqOMzc+OjXsEs2YMO5s/ofO8Byr75d2xJmeJvnpsMcYOXvMCI1r2gNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7zNBllJ57TqJECrUWulZSwdc+NFEb71Cz6NY37u5OKU=;
 b=ZN5FdPdDD0M3ovHFO1F8Nq8o7flSH5egU/LhgeRcmACJakKTcokbzKjeOvSUKQNOoiLYYgfGPCZxYi/Tqqsk7ih1zCjPHPntsxl9EDtaPjOhAi0Q6dlW6+x9Q7+UdNVupiwfe776nHMPX5ukRlllkm2+TzTFm6zp9wOqiNWAaVk810ah0NjkjJy72EfDKkL6UzLY1Uah1t2a0D6mm5gkWw8iECPDitaSPjXZrW83HTrnLdr3qj9urliY03oNmrYkAWV+psELHl3q1pY3cttyZJAqcTA6yOM6NItjr2mwu5YaQa8GH/iVUHAumucOWwhoG1Ga5zwvD+Navz0f20U/qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB9136.namprd11.prod.outlook.com (2603:10b6:208:574::12)
 by IA1PR11MB7919.namprd11.prod.outlook.com (2603:10b6:208:3fa::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 07:29:05 +0000
Received: from IA3PR11MB9136.namprd11.prod.outlook.com
 ([fe80::37b4:37a9:4f3:518b]) by IA3PR11MB9136.namprd11.prod.outlook.com
 ([fe80::37b4:37a9:4f3:518b%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 07:29:04 +0000
From: "Duan, Zhenzhong" <zhenzhong.duan@intel.com>
To: Eric Farman <farman@linux.ibm.com>, "qemu-devel@nongnu.org"
 <qemu-devel@nongnu.org>, "Liu, Yi L" <yi.l.liu@intel.com>, Eric Auger
 <eric.auger@redhat.com>
CC: "qemu-s390x@nongnu.org" <qemu-s390x@nongnu.org>, Matthew Rosato
 <mjrosato@linux.ibm.com>, Omar Elghoul <oelghoul@linux.ibm.com>
Subject: RE: [PATCH for 11.2 v2] backends/iommufd: Delete FD during backend
 cleanup
Thread-Topic: [PATCH for 11.2 v2] backends/iommufd: Delete FD during backend
 cleanup
Thread-Index: AQHdgQ/n0YVfEiTV00afhPL9QpIfbrdHx8Eg
Date: Tue, 1 Dec 2026 07:29:04 +0000
Message-ID: <IA3PR11MB91367958D9EDF32DDB8B755F924D2@IA3PR11MB9136.namprd11.prod.outlook.com>
References: <20261130211450.3871691-1-farman@linux.ibm.com>
In-Reply-To: <20261130211450.3871691-1-farman@linux.ibm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB9136:EE_|IA1PR11MB7919:EE_
x-ms-office365-filtering-correlation-id: a2053061-132b-41c4-5767-08df4f7cc6fd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|56012099006|10067099003|261022075727099003|261028144727099003|261026140227099003|261102123227099003|261021135927099003|261022105027099003|261021121427099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: mOhO7n+ylM0sLY2EuLcWwK3UcXw2bvoF0nKRYRnM0IaJzZn2s94w5iikJ6UBvq0hnuRoBN0Vz9dXG6TMAgWPBzT93KjTlqRx6LrkjgnFnUDz7eEhZhJHXJeOM7X8qGMUeJIjdgAmqEIOT8TDi3etJKaOf/Fgu++twaVusWkFNe/0sIhDV8amtaVbUVkzy42Soc0yTk0A43GOwZTtZsXGLXs7TCU4VYqOJVHMGwu/j8Oxstxse+DqhwwgpJuboAx7qd3GexAcH21QBrB4G7RnDTHPhhQwLteN2AQ3M5QENRIbl3Hcbt++YmTCyG1Qp5BMJvw4kgwBSUxdAIeO3GHD0jwkf5IoHa98ZSmahj3v3JYUt99hoYPEtannQhybTfjwPtSlLrsJ7lYLdsL/rYmonJHMGuc9Rqbhg6IuARL0BP1CynbLzCOsbcqzQhTxXkfS8BFEiqc+gaxQVvYwD8xlr7VKL1us7GvVWtVUKWx9OVztDtJy//x86iu/2n/kpVNA6IaCvVjLxjKjOBdduzXV5HDPj4dC+Tt0lkFnv61J1Qw2WzdQ+8VH5+WN0qU7pxcOGm6A4QL4l5AJ1T+3e2tJRoEEGhQsYQ4J0bSIJoD3eWR7HLJerKW1F+HtrT7otvy2VtHdbsbrAOzYmY2lzVa8s11H8SpMM6KBpO8AGzTLRn0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9136.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(10067099003)(261022075727099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021135927099003)(261022105027099003)(261021121427099003)(261021123027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?j8H9GkzHxof+3ybu0Q0zQY73XY3wzL4nGnSm+4KepeNxTqt/BrgSTnWmASab?=
 =?us-ascii?Q?h6psSE9RCMkd71Iaig4M6gYbJwb/wM73Uq/34Huv8rek741PbqdUAvL1Sebo?=
 =?us-ascii?Q?J/izLPDl7inz0Iv3l6TwwyuPUS6k7JEPs9lQIikT2Km92qa097lbdaydMRoO?=
 =?us-ascii?Q?0gJb9c1lMY3jB1hh+r/h58Hpbph4Y5001Koo0zIDoKU7SllJ8z5iCyQZCLc/?=
 =?us-ascii?Q?NWbEEdgPhRQdYiJXbEsEPUpVfE9SXAtv6chL1gcS+rgX0TROI+UvqxIIXzSj?=
 =?us-ascii?Q?W3vsf4cjrN6JpdnTBCndkW1GeROu5TT9vC+Bxt5qxcQpberFsBFWw0RmhhSt?=
 =?us-ascii?Q?wQFYiBJcXve59CXRS+6ZXSoKKUtIgCZ0Qv5scbWgGtz3Fvs99CDpsreNpKnI?=
 =?us-ascii?Q?vDuNl/kBF/GJhpvVJGy1ZJ13WhoNN62Y6w8QGU9lwFBcOsaYEj1ul40LaQHR?=
 =?us-ascii?Q?ZBSiOtn+o35YLP09X5JNVjCDYUJda/6fXaPyNEvo3psEmwyQNVhrdk6IEBvH?=
 =?us-ascii?Q?rbvkQ9Bp6m5cMseC1hfAPRLvGPUIyzQuiByohf2A+qK9r8NeCRUoDsXJhzPK?=
 =?us-ascii?Q?T6C3vSdhG/CtC6r0z3Y2cvcE3ydmEE1XpRrcJuDDF0yaA8Nxtsna6L3r3Mvm?=
 =?us-ascii?Q?U1P1B45lKv/6u/Tu1yNLsguw537xeD+YNuoIOaveq1nmG1MQXZRz9QmrouR5?=
 =?us-ascii?Q?GAv+d5Ad7BW57r7YiSB3DR/S74qLw0mTPN0deniGAfxJLPFdt0vbzj0H6KVy?=
 =?us-ascii?Q?SWUtgO5ot8/KtQxcbpXFvpW6suJ03kRAmcyX7L20VZUvXtJCnMNMDAVp/7fS?=
 =?us-ascii?Q?U8cqNyq/WyMszltuAhF5S17c5YtPWxXAvQ0liYUA3bkVgO/AcmsS8MoVHQzm?=
 =?us-ascii?Q?P5g5BO2vvoaw5/k3qGx8aeexR/W9HE2bF2aZsmfEfSs/ZgGw5uUUJ9oarEba?=
 =?us-ascii?Q?eAzg/CFGwWdYWHVt5kURvFe7W/KeqNQgn4s0XRuhDdjY8As5GyQs25aI5P+u?=
 =?us-ascii?Q?wTxoEczyakTEZyAcSOeJd2g/iwemoFj0zby3Vq4o8LFssOHvYQhAYiqwO0M3?=
 =?us-ascii?Q?dsYLQ3esWcT5oRfpGIO5a2a9SYM7keAOUvTSHDEI3B2CSC6Nljno0HRnXfUH?=
 =?us-ascii?Q?lBS9ZHZ2pWKWr1souVvpNTw4WKcqnpEOuwJf15tHfEYs1wMPSI6QAfYFZHnb?=
 =?us-ascii?Q?ZIrYke6L5BWSqa9qrouxTov+nbq9GiNqJaYOB1+W2SICBkWyT2LGk/FVGodx?=
 =?us-ascii?Q?SBUYfkfKUCZz2zrKfblEqzIeMD1fKnWW3oc15e4q+u2ixb4UeB93zZyOzCUw?=
 =?us-ascii?Q?N+C+kPLcngnr5Ino0OkanzF80SWiseU+KOCyRVQVgEqa5Axc+edYEuPy5H7J?=
 =?us-ascii?Q?Y9wWiQ1sqJhdwXfa0qIbXNwlDnQWbZUEY6SfJWbxNCZB9GY05l9Ud7ymCSBN?=
 =?us-ascii?Q?qGxNCDRDfOoaL79ojWqw4sFbZRHjtF6PK9rEBljt15zxx/rsy6OahE/Jm2kN?=
 =?us-ascii?Q?l/xLAxtWDAdTeDH+W7tRw/qrjOYpQT9u1IP3LyAcgMcPMlJoaeGnpnTxKD0Y?=
 =?us-ascii?Q?J8HA7blOpsGM9K883UT+UZofCVmArjpVMZjpDvUwhUWfLAAhvIDhb7mzZIfu?=
 =?us-ascii?Q?4pwBeklOWBpn4FvcrZaAv27xuqJg49/ARchWKNkz09bWXsi7QHsJhTyc4f8w?=
 =?us-ascii?Q?QMi7aY/NvO7c8aLWsj0mjfsy1Mv0buBKX6PnzGrEkNOQ1gJMg2KYhQH0iXqm?=
 =?us-ascii?Q?iDea8JQM/g=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: djma13sg15kp832zkNec/Wb9erX2mrY5qdsQ40Yhm7RErYTcS2dp2oUO7gVClWKFQGlGIbZkc70NBfK1Cqu1gJP5HjqCJ8+FKoxaMVaFmFhAEPmP+Xb3r6D+tBiY7deA5sM0V0x7gQEloIcs1v11j2c7jZ/qDdw1VJxWaVDtaTqj3ByhjmWex3+JDnVk1m45Ikfv8QjqlKc1q1ph+m4m5p9G+DuMwQY/bdWoh2lTeuIq7fqjsvrL6+IGEc4cye/cFkeIeQtAxWOe1ERWofA/Kj3H+BxwyNwhKYHlOyoi2lb+LEoJPRrpAhMpk9OepmGNvVYb3pOUQkhLyxL2SuptUA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9136.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2053061-132b-41c4-5767-08df4f7cc6fd
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 07:29:04.2420 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JhwzCp7mVHjaOrzKdCADvV10BOVeLpzb8pfkpbwF9GTbQ+Uvr2HDu0Di3rwyq3iFQUpccOHTn50TgyzbLFn8OuV054MJjpz/N/98WVwk9yY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7919
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.198.163.13;
 envelope-from=zhenzhong.duan@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



>-----Original Message-----
>From: Eric Farman <farman@linux.ibm.com>
>Subject: [PATCH for 11.2 v2] backends/iommufd: Delete FD during backend
>cleanup
>
>Commit de8002534892 ("migration/cpr: forbid saving duplicate CprFds into
>hash table") added enforcement that the hash of file descriptors be stored
>under a unique key, and will reject duplicates in the table.
>When using a device with an iommufd backend, performing an unplug and
>replug presents the following messages and subsequent hang as reported by
>the host kernel:
>
>  virtqemud[1172]: internal error: unable to execute QEMU command
>    'object- add': cpr fd 'iommufd0' id 0 is already registered
>  virtqemud[1172]: internal error: unable to execute QEMU command
>    'closefd': File descriptor named 'iommufd' not found
>  kernel: mlx5_vfio_pci 0004:00:00.0: No device request channel
>    registered, blocked until released by user
>
>What is missing is the cleanup of the iommufd fd upon the unplug, such tha=
t
>a re-plug is able to create a new connection with a new fd.
>Add this to the iommufd_backend_prepare_delete() routine once the user
>count drops to zero, to allow subsequent (re)plugs to succeed.
>
>Fixes: 2a3f0a59bd64 ("vfio/iommufd: preserve descriptors")
>Link: https://lore.kernel.org/qemu-devel/133cca35-7ff1-4010-9ad9-
>4b3e32ed3e17@linux.ibm.com/
>Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>
>Signed-off-by: Eric Farman <farman@linux.ibm.com>
>---
>
>Notes:
>    v1->v2:
>     - [ZD] Add explicit close(fd) in the cleanup path
>    v1: https://lore.kernel.org/qemu-devel/20261113134335.2451039-1-
>farman@linux.ibm.com/
>
> backends/iommufd.c | 5 +++++
> 1 file changed, 5 insertions(+)
>
>diff --git a/backends/iommufd.c b/backends/iommufd.c index
>ecf4caee1a8..ef3b41e7788 100644
>--- a/backends/iommufd.c
>+++ b/backends/iommufd.c
>@@ -72,6 +72,11 @@ static bool iommufd_backend_prepare_delete(UserCreatabl=
e
>*uc, Error **errp)
>                    object_get_canonical_path_component(OBJECT(uc)), be-
>>users);
>         return false;
>     }
>+    if (!be->owned) {
>+        cpr_delete_fd(iommufd_fd_name(be), 0);
>+        close(be->fd);
>+        be->fd =3D -1;
>+    }
>     return true;
> }

Sorry, I wasn't clear. I'd prefer to close the FD in the finalize
callback, if complete() fails, prepare_delete() is never called,
so the FD would still leak. Something like below would cover
both paths:

@@ -41,7 +41,7 @@ static void iommufd_backend_finalize(Object *obj)
 {
     IOMMUFDBackend *be =3D IOMMUFD_BACKEND(obj);

-    if (be->owned) {
+    if (be->fd >=3D 0) {
         close(be->fd);
         be->fd =3D -1;
     }

Thanks
Zhenzhong

