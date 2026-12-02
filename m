Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1CE606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 03:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=UjqO8abR;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=a40CSeCr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYan7-0004uz-NS; Tue, 01 Dec 2026 22:13:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYan3-0004tJ-UF; Tue, 01 Dec 2026 22:13:55 -0500
Received: from esa1.hgst.iphmx.com ([68.232.141.245])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <prvs=7894fefb8=Alistair.Francis@wdc.com>)
 id 1xYan1-0003EQ-JP; Tue, 01 Dec 2026 22:13:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
 t=1796181231; x=1827717231;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=G6JrMnrmJlbPQcaf8+wShfR26JM0DBigx0sIvbtgPV0=;
 b=UjqO8abR2YdNCc3j1ls+/Ky0gHcjMW7REF+Ii5MSWIi9LXy98lk9Il2i
 qjcywfSIAxeU7tk+/IdtKkVxzU+c21wE2uW64nSqJJL8SWB5Xh45MVCJp
 1UaMm+jN9DWFm6WNMVM027+x0PSfxNz+0TsTVUROxt0XgWy+jQUGTjDIt
 wECE+Dm6KHwg0GSIPsMbwXioX2KBJdk9BQLC1G/Y357z1d+6iaXC6AMAG
 im5wkAv9jgbxqmMM/fsSDWs/H5tx+Y9mrhjAuWoC+jZHmJQ46qSLD794H
 PHk49cR3OVic59yfnzqkv2MCfC9HdNqd6tbNd7SE0p89EJANQjKUiAwtn A==;
X-CSE-ConnectionGUID: laYSs1JMS/KTG+UtBUB+yQ==
X-CSE-MsgGUID: 6WOuyLXGRoeUgvCqbVspcQ==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; d="scan'208";a="162196600"
Received: from mail-southcentralusazon11013027.outbound.protection.outlook.com
 (HELO SA9PR02CU001.outbound.protection.outlook.com) ([40.93.196.27])
 by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 02 Dec 2026 11:13:45 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JNf+ilz5ORxe+Mc4OF+Z7c/GLqXxi/7uGbSP5YnjcmFVBanLdKcg/ew1rAsIQK+lUv+SO8RPBhG+PZlG0zbCeb6DLZjhibJHY8yBpsKJVMtnilsd4Rnu1wq++tgc6f9gJleh9GLh2gxRgDyd8/IshF3Qg/AeDnGpmcDPimrVnnVIF+UCkkLWSNDQlQUyxE39r4n9zN+5hJ+6JQ+hONAhd7if5Pwk8zFJa0XSFo3ethVTgd0EB/ZZWOB5SMGYEQIF0yol38XQFMPa0/pkrRmpRlPkiwi2i4F1mAeSZn2IfYGsEsTIEj8Q/KRAYzpkIhbj6A30LQIrOzXkSH1QGPcu/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G6JrMnrmJlbPQcaf8+wShfR26JM0DBigx0sIvbtgPV0=;
 b=Ht0u+D0ZfkYFRocTlmSiFFJX/9D+VF76xvZWmivMdYb+M4dUMbctnOR4S/q3IktoWyfWBcRSZlGXEiM9/rZkd8/n71vWNDwnXE8MX+tXaIwkXj4+NgRUKmwMqOn3ZmzkoHeXOudZhpp44I13QsGUpszMK1Cm5CcAa2F8iUTYaEF6I9KSO1RkVUP1VoRJvQm6NVVWbAWDhI0TLmGx5cZKSmxyo9pkoQAohXW/NlTTHr28LBSCGDzJe0gcLgAATvuNVkSMP002gVYC/9+b19UYvQ11RmVWZLoP+s/obCJ7QogU1ORsefDsnuec2JpytyeKz78P+rfV5WtpNZaT1KLM6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G6JrMnrmJlbPQcaf8+wShfR26JM0DBigx0sIvbtgPV0=;
 b=a40CSeCrfMe33N0qY9hAxEUyGpZwAdKs+dz7ao5EGBQDQFm24uagMjhx5ZNIwlB/FwSMigB/sQHfHxz3u507aWL9qYB7+6TXACtHsnWJTu0W5y6Z9tnQRri9Y3ZgdhE15q0KQZBzOpPZ2w/adpDaK+Kz3yi4t1a4/JfJ+hKSAmU=
Received: from MN6PR04MB9359.namprd04.prod.outlook.com (2603:10b6:208:4f2::13)
 by MW6PR04MB8800.namprd04.prod.outlook.com (2603:10b6:303:240::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 03:13:37 +0000
Received: from MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77]) by MN6PR04MB9359.namprd04.prod.outlook.com
 ([fe80::e729:bbef:5a37:2e77%3]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 03:13:37 +0000
From: Alistair Francis <Alistair.Francis@wdc.com>
To: "daniel.barboza@oss.qualcomm.com" <daniel.barboza@oss.qualcomm.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-riscv@nongnu.org" <qemu-riscv@nongnu.org>, "palmer@dabbelt.com"
 <palmer@dabbelt.com>, "chao.liu@processmission.com"
 <chao.liu@processmission.com>, "liwei1518@gmail.com" <liwei1518@gmail.com>,
 "zhiwei_liu@linux.alibaba.com" <zhiwei_liu@linux.alibaba.com>
Subject: Re: [PATCH 07/15] target/riscv: allow zicbo insns to run without RVS
Thread-Topic: [PATCH 07/15] target/riscv: allow zicbo insns to run without RVS
Thread-Index: AQHdfN/UROcR+av1DUu4xTitA7LSr7dJHHyA
Date: Wed, 2 Dec 2026 03:13:37 +0000
Message-ID: <90016aeed2c8f47c0482feeee7b9876ccc5ac620.camel@wdc.com>
References: <20261125132015.229955-1-daniel.barboza@oss.qualcomm.com>
 <20261125132015.229955-8-daniel.barboza@oss.qualcomm.com>
In-Reply-To: <20261125132015.229955-8-daniel.barboza@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.1 (by Flathub.org) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN6PR04MB9359:EE_|MW6PR04MB8800:EE_
x-ms-office365-filtering-correlation-id: dbe92cfa-de17-4175-e4ad-08df502241cf
wdcipoutbound: EOP-TRUE
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|1800799024|366016|376014|11063799006|4143699003|6133799003|22082099003|261009223027099003|18002099003|3023799007|261021121427099003|260925022911599003|260925021311599003|260925021911599003|56012099006|10067099003|261026140227099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: uAOqIZg+vvSP+M/r8gzTTDvObdCr76O4ogGTyiKyoqUS0QFZO06rGyVFlTGnrPvy7qiskCEoF5I/OLVtQ40l4Zv2Ww5mj8FIVCZ61vUNFtlEnnVw+pVW+cC/c3I+pjppa9x3jMs8VDYOzJk2cWAPDPUhr/gpOzWX3/+I7y/E5K9b4FEpvE8kzpIo0DtlS3dEtxtc65fBxuUPg5tmnKTv3dE848x04meHhvEnBNWmd51uf1eXR+XU0uwjxFEjN1VmPTLngD+VTGhEaDx73TES20uJmdi23ryjTq97dh0My71bMC+i58WGvgNF0op+xb280cJSGkiOzvna9PSJULilywrbPlutDSFOmlVfWxxSnPCh/foN/C5HnpLFK8OMCGYaoZcUxwlUwT61LgLYhtrd1qu/AcD0++DCSpLQr4+3Cszgjg4/Xw8JjePpzl9bQQHHgxhMNhqC+KOfohuG7vZnZ2x/h3N6pmDjyOIl6EB6GBbs+Z7p3NZO31JCU3oOjZRuPBQppyq8m2oH6EsoDOjSRcy1kutEQvEDeBHYXWe69IMS1ZKWsHjZ8upOU7qrRWVeFTMN0bkkBZrwQ1iZFlZkuXjRHyKPD6UcJMxgHf4KTFOCbtB7N2xqDYpTIkLhtFXtAm967JI7jA1ziI23zmjCbffotf1/cIGhbMRAE+yYK9Kz7TKbL4nmA0HE/PyAd//Z2qFstEv+wOFJhIWobGdZpQ9aIERNyZUYdOVM408RjhA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR04MB9359.namprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(376014)(11063799006)(4143699003)(6133799003)(22082099003)(261009223027099003)(18002099003)(3023799007)(261021121427099003)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(10067099003)(261026140227099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021123027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?a3FrZzR4ZEg2bUU5K0VDTWoxTUJnYmRZWUJuMWE4TTcwSytsSnBqbHRKSk5p?=
 =?utf-8?B?dkFUU3RkYzFtampKTzZ3bzJ1cjRqNzZabVhNWDhKTkExQ0Z4b2RBemkvaVZ4?=
 =?utf-8?B?OFFDellyZ3grTG5kTEgvVmdMeTdmTDlhZm1lVmFMK1JLME5mdVpQRUEzRmxX?=
 =?utf-8?B?SitUM1hmeEIxRHF2am5MTnU0RSs0NnB1UEVxVGpna2N6cHJBVzBXemJwa3R5?=
 =?utf-8?B?cWJqbDFxRzZic1JBS1ArNUlTVmd0Z1RVYmtDdGlLLy9LRmw1VTRXclNMN0ti?=
 =?utf-8?B?WDQzMWIyMUVmS09iTzhGTWV2dWtQQ2E1M1VOVFUxQUovWUZGYU5uQ1h0WmJC?=
 =?utf-8?B?aXk2TE1BR0ZINzVQbVEzK3JDU2NTSlZjd2I0Y1FSVkdEUXhWVkZFeHdJRHor?=
 =?utf-8?B?S1c4WWJNd1c3RUNsOFFRMjBWVW9ZVHNjOGxlRWhVVGZmQUlKRDFRVEVXUFNV?=
 =?utf-8?B?UWFjRDhXRmppYTZRVWJQcU5KaW0xaEhjOW9RMnBDZUtRSnNFTDJZOTRRbTdM?=
 =?utf-8?B?WUdaRkJjWDFrcjl4S0VaM0FpOVo4Z2FWQ281bXFSQWc1bFF0ZmhWRmExNUhB?=
 =?utf-8?B?U0xNdEI2eEpnamRoN2t4Q3h2Tk5sbHVZZFBuekxSN3VKWGkreVZTS3ZxOUM1?=
 =?utf-8?B?ZXNwd0lpM2RIOTVYTUo1T29DUzVyQ3NyNlFYWjhYUXpiZzJEaGJPZTBzSGs2?=
 =?utf-8?B?RGVBTkE0OFp2TS9wS1JLbk40c1kzK3FWblVGY3U5amxhajFBd2JtV1dQZ1A5?=
 =?utf-8?B?VlBvU1cvQnNGY2VwbTlpYXAyVWxnTHNBQXFqNEU5cHEydHRrTFc0OFpOSi9I?=
 =?utf-8?B?Rjc0SUxpMVRSY3prKzdiNjJVd3Bia0NsYkltSmRlZEVWamNIMENJaXprelFh?=
 =?utf-8?B?QUI1ekREOWlJcnMycVgwYlJ6ZnpQSTRuelAyQWVFeE04V0l2OWVDaUx6Qlkv?=
 =?utf-8?B?amJhbFU2NS8raUpVNW5UWEwvNk9uMzlYOVhxeDBkVnpBWGVFWkM5cW9XTEhG?=
 =?utf-8?B?VWI2U3oyV2ZXbWF2b3dLL1Z3eFhnQmpNYlUwTGR4TW9BckR5T3BjajZ5eCt6?=
 =?utf-8?B?UVRkdXp3U0Y1ZWpLNnJNY2RyME9MR2NKZVlZTm5NeTkveWtCSUlaaU9FZ0J4?=
 =?utf-8?B?TUxDZ3dyMGxYbkoxNUc4UVlBaVI5LzBLekgwdG9BUEI0OExnWEYvN0p0NWwy?=
 =?utf-8?B?OTM1WG04enRyOFNMd2hFQ2dZVllJYUx5RnF6YmVjb1FZb3dPMGxJbmptZFZw?=
 =?utf-8?B?S2hiei9yaUUyalhGRjhNT05TNU1YSUQ2ZzRvZXJPd3YxSVRGWk5PdkI1b3I2?=
 =?utf-8?B?VGhQZmV4NVpjNWRlWThDWE5hSXI1Vlp0M0xCSzZEQ2FtVmx2TldOY1BLQUlG?=
 =?utf-8?B?UVlqeFZtbHBQNzJPNmtFWW1nOE9RUS84VDNJRXJlYm50WEtVUktqRFFxdS9D?=
 =?utf-8?B?TEFGZGtHMllKd1ZpV0pud0E0VmhHTGVCbExMY0NrT2wwL0piUnVicFdDc3pw?=
 =?utf-8?B?UnFSc2RZODhtREpUUHhVVTVaNWpGMW9GaHlSSjNKSDFPTnRjdFNsRVU2b3Zs?=
 =?utf-8?B?eVp3blVweW1JaGg1RnVLT1phWHV0aVJoa1FvakFSQjRNb01SS3A5cXk4dXFV?=
 =?utf-8?B?KytYWHFWYmFjNVZNVDN2UFFTR0JxUXBlYUlrcGNSM3ZqUHpMSHJvamhyZkVh?=
 =?utf-8?B?djRJZzFVazhOaGhSSnRTMjN2bDcwamlRWnBIZW16aEpRb1FsTnY4VUQzK3ZE?=
 =?utf-8?B?MDkxS0RtbXpxR1paMmw3S1BveHNVYjFDMTc3UnJiWFY0VDhIUFdDRmExbGFY?=
 =?utf-8?B?UmNxSkY3dTFjVURNNU1JdkRJSlJYMm13ZGpTN2twTjZrSGJJT0U4dFJWaFdu?=
 =?utf-8?B?VWp5SWo1MGExUTBlQnJvcFMwVWxIaVhCMVlVWExIWllnMHVRc2FReVFSajIv?=
 =?utf-8?B?bFFMWEhmSzFIM1JyTHRUSVVUQ0xWYnpGTzlIOWFXU010U0NYVmVEVWhPTEFW?=
 =?utf-8?B?ckIrOXhiMGZ0RzZJZU9vWERYbTh4THF2c0Yza2tjWDFYR2Y4RnNrQ3VDTmNU?=
 =?utf-8?B?YjBkdFBvK041S002aGxFc0tETGFZajJuYndOdnRLYzloS2NwL21Oa3VsajVE?=
 =?utf-8?B?RmRjK2cxODdoMTE4KzU4cnVJSm5lREFjSXFmQlVyQTZYVnMwcXJFYklCdGpj?=
 =?utf-8?B?d3JYTHZhcmNqT3RBV0p0azVVUjZNOGVaa2k1a1hxVXV1b25nNFFVMGM1SWJ6?=
 =?utf-8?B?Yk95T1pEb1BwaDJoTlF5ZEF1eURSRVVaUW8wMHk2eVY5WjNWd2hSd1llbEk2?=
 =?utf-8?B?TUhxNGh0ZEZJZmtiK1RMSVcrbjNCUG5pOUVHNDNrYUJJWUlSSEZreWp2Mkpa?=
 =?utf-8?Q?l/o4hEERzS7qQZjA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <657045CBF2E77D44865F98E3F5637D20@namprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: U4m0A5ZBJmVFJ4O5TEmlqIC2NNrb5UY3UnUPY1/ALU7sr3tDaUCkNxtOOqkc8RFaS/Ri8UFHz7+5OlRPbjeVqP6Di1z5fV5iFfRVO2vLY+kSHiy//J9t9LcAfPRz5m71OPxefYR5P1/YTTPCg1Hpb9b654d3ZQH+5nkBLQInhqcGFhu97LL85OrtnDI3JmdNsqUz1nti1ot5wydzQICtQUpUuR1B2CZC+5LHNoOY6QBnUpbjBTUHd82mJHU3FBzbW0tuZqWn4yLjP1Jj3xz7O1LkCrV5Icc3BI6rBfvQuGLXJU+9cQzSETfv9VAyDiXQWogo7QAP0D/+mJRaoUiDHg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: j0FLKXhRCecBG11FbEol7eJXbGmFq8Z3JtrZTpKsc+dPCp79DLO47Ad9EPDiULRGIAIbaombbd+PwatI9f9OpoqCDGX/u5YqVHtAw6wzkpKrMpwQsWmOr42X5IX90FVvkCrk+wMVOc/yi8vuvlgAa1Qy4kKIH1m5goUCK8LEo9BCh8FTvl4EfaeoaXU3TT+QiPLMvd65tiWKSPL8UmxqlamseJ16YjBsrIFqTRMBKvMv0JX5PZ2h4J/pyD1WNNYluNAejJ1/gBT93FBXpPhEtR8EsJ4my1ePWLFT5G/r72tsvZihzfOEAHeB9bkQvHdaKqUQkw9T/GEJRhkg7BZ9BzTcqYp6jTKSb2CC/ylBWo6O+wTTHql5BuJwTZcl80iui4G5iIMq2N0VUbtqil3/0jyRQGOKx3in4pLea9gEVzNUrTWKsank4xLlo07EhehBLAkyupTBbG1x9agA/0CKOabhIQXpNA2DnI+Jy8cPD11TSQwoCV504irttLhfQR2ROVhL/8TYNmAp1ZbbT5lI8/0ij6LFPW5DbrLQJFQCYPFXQAVGaF3r6I2Nfx/lhckRuSf/bNIG9dF1zoccTjDzLCmUaldw/jzBmORErOP80jRp9xtn1wKjSyZj6V1M9K5M
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN6PR04MB9359.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dbe92cfa-de17-4175-e4ad-08df502241cf
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 03:13:37.2717 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 04LjZjeiSoCNtjoewgKmvMsUg1mqRYyhXcahRWJ622NkGdUQx+RJQSvBcl1McD0SxkH+8PH+RWRiMHJ7bPYUT9EELQto9UKw8jjqSMm1tvM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR04MB8800
Received-SPF: pass client-ip=68.232.141.245;
 envelope-from=prvs=7894fefb8=Alistair.Francis@wdc.com;
 helo=esa1.hgst.iphmx.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTI1IGF0IDEwOjIwIC0wMzAwLCBEYW5pZWwgSGVucmlxdWUgQmFyYm96
YSB3cm90ZToNCj4gY2hlY2tfemljYm9fZW52Y2ZnKCkgaXMgdmFsaWRhdGluZyBhY2Nlc3MgdXNp
bmcgUy1tb2RlIGNvbnN0cmFpbnRzDQo+IHRoYXQNCj4gYXJlIG9ubHkgcmVsZXZhbnQgaWYgd2Ug
aGF2ZSBSVlMgZW5hYmxlZCBpbiB0aGUgaGFydC7CoCBJZiB3ZSBoYXZlIGENCj4gaGFydA0KPiB0
aGF0IGhhcyBNLW1vZGUgYW5kIFUtbW9kZSwgYnV0IG5vdCBTIG1vZGUsIHppY2JvIGluc25zIHdp
bGwgYWx3YXlzDQo+IGZhdWx0Lg0KPiANCj4gRXhlY3V0ZSB0aGUgZXhjbHVzaXZlIFMtbW9kZSBj
aGVja3Mgb25seSBpZiBSVlMgaXMgcHJlc2VudC4NCj4gDQo+IEZpeGVzOiBhOTM5YzUwMDc5M2Eg
KCJ0YXJnZXQvcmlzY3Y6IGltcGxlbWVudCBaaWNib3ogZXh0ZW5zaW9uIikNCj4gUmVzb2x2ZXM6
IGh0dHBzOi8vZ2l0bGFiLmNvbS9xZW11LXByb2plY3QvcWVtdS8tL3dvcmtfaXRlbXMvNDU5Ng0K
PiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgSGVucmlxdWUgQmFyYm96YQ0KPiA8ZGFuaWVsLmJhcmJv
emFAb3NzLnF1YWxjb21tLmNvbT4NCg0KUmV2aWV3ZWQtYnk6IEFsaXN0YWlyIEZyYW5jaXMgPGFs
aXN0YWlyLmZyYW5jaXNAd2RjLmNvbT4NCg0KQWxpc3RhaXINCg0KPiAtLS0NCj4gwqB0YXJnZXQv
cmlzY3YvdGNnL29wX2hlbHBlci5jwqDCoMKgwqDCoMKgwqDCoCB8wqAgNSArLQ0KPiDCoHRlc3Rz
L3RjZy9yaXNjdjY0L3N5c3RlbS9tZXNvbi5idWlsZCB8wqAgNSArKw0KPiDCoHRlc3RzL3RjZy9y
aXNjdjY0L3Rlc3QtemljYm8tdW1vZGUuUyB8IDk4DQo+ICsrKysrKysrKysrKysrKysrKysrKysr
KysrKysNCj4gwqAzIGZpbGVzIGNoYW5nZWQsIDEwNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9u
KC0pDQo+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3RjZy9yaXNjdjY0L3Rlc3QtemljYm8t
dW1vZGUuUw0KPiANCj4gZGlmZiAtLWdpdCBhL3RhcmdldC9yaXNjdi90Y2cvb3BfaGVscGVyLmMN
Cj4gYi90YXJnZXQvcmlzY3YvdGNnL29wX2hlbHBlci5jDQo+IGluZGV4IDUyYWE1NDVlZWMuLmRi
NGNlYTMyNmEgMTAwNjQ0DQo+IC0tLSBhL3RhcmdldC9yaXNjdi90Y2cvb3BfaGVscGVyLmMNCj4g
KysrIGIvdGFyZ2V0L3Jpc2N2L3RjZy9vcF9oZWxwZXIuYw0KPiBAQCAtMTcyLDcgKzE3MiwxMCBA
QCBzdGF0aWMgdm9pZCBjaGVja196aWNib19lbnZjZmcoQ1BVUklTQ1ZTdGF0ZQ0KPiAqZW52LCB0
YXJnZXRfdWxvbmcgZW52Yml0cywNCj4gwqDCoMKgwqDCoMKgwqDCoCByaXNjdl9yYWlzZV9leGNl
cHRpb24oZW52LA0KPiBSSVNDVl9FWENQX1ZJUlRfSU5TVFJVQ1RJT05fRkFVTFQsIHJhKTsNCj4g
wqDCoMKgwqAgfQ0KPiDCoA0KPiAtwqDCoMKgIGlmICgoZW52LT5wcml2IDwgUFJWX1MpICYmICFn
ZXRfZmllbGQoZW52LT5zZW52Y2ZnLCBlbnZiaXRzKSkgew0KPiArwqDCoMKgIC8qIFNraXAgUy1t
b2RlIGV4Y2x1c2l2ZSBjaGVja3MgaWYgd2UgZG9uJ3QgaGF2ZSBSVlMuwqAgKi8NCj4gK8KgwqDC
oCBpZiAocmlzY3ZfaGFzX2V4dChlbnYsIFJWUykNCj4gK8KgwqDCoMKgwqDCoMKgICYmIGVudi0+
cHJpdiA8IFBSVl9TDQo+ICvCoMKgwqDCoMKgwqDCoCAmJiAhZ2V0X2ZpZWxkKGVudi0+c2VudmNm
ZywgZW52Yml0cykpIHsNCj4gwqDCoMKgwqDCoMKgwqDCoCByaXNjdl9yYWlzZV9leGNlcHRpb24o
ZW52LCBSSVNDVl9FWENQX0lMTEVHQUxfSU5TVCwgcmEpOw0KPiDCoMKgwqDCoCB9DQo+IMKgI2Vu
ZGlmDQo+IGRpZmYgLS1naXQgYS90ZXN0cy90Y2cvcmlzY3Y2NC9zeXN0ZW0vbWVzb24uYnVpbGQN
Cj4gYi90ZXN0cy90Y2cvcmlzY3Y2NC9zeXN0ZW0vbWVzb24uYnVpbGQNCj4gaW5kZXggODdhMjYz
ODllZS4uZmQ1MmQxZTRlYyAxMDA2NDQNCj4gLS0tIGEvdGVzdHMvdGNnL3Jpc2N2NjQvc3lzdGVt
L21lc29uLmJ1aWxkDQo+ICsrKyBiL3Rlc3RzL3RjZy9yaXNjdjY0L3N5c3RlbS9tZXNvbi5idWls
ZA0KPiBAQCAtMTQ2LDYgKzE0NiwxMSBAQCB0ZXN0cyArPSB7DQo+IMKgwqDCoMKgICdjZmxhZ3Mn
OiBjZmxhZ3MsDQo+IMKgwqDCoMKgICdxZW11X2FyZ3MnOiBbJy1jcHUnLCAnbWF4JywgcWVtdV9h
cmdzXSwNCj4gwqDCoCB9LA0KPiArDQo+ICvCoCAndGVzdC16aWNiby11bW9kZS5TJzogew0KPiAr
wqDCoCAnY2ZsYWdzJzogY2ZsYWdzICsgWyctbWFyY2g9cnY2NGdjdl96aWNib21femljYm96J10s
DQo+ICvCoMKgwqAgJ3FlbXVfYXJncyc6IFsnLWNwdScsICdydjY0LHM9b2ZmLGg9b2ZmLHppY2Jv
bT1vbix6aWNib3o9b24nLA0KPiBxZW11X2FyZ3NdLA0KPiArwqAgfSwNCj4gwqB9DQo+IMKgDQo+
IMKgaWYgJ3FlbXUtc3lzdGVtLXJpc2N2NjQnIGluIGVtdWxhdG9ycw0KPiBkaWZmIC0tZ2l0IGEv
dGVzdHMvdGNnL3Jpc2N2NjQvdGVzdC16aWNiby11bW9kZS5TDQo+IGIvdGVzdHMvdGNnL3Jpc2N2
NjQvdGVzdC16aWNiby11bW9kZS5TDQo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0DQo+IGluZGV4IDAw
MDAwMDAwMDAuLjRjZTkxYmFhZmMNCj4gLS0tIC9kZXYvbnVsbA0KPiArKysgYi90ZXN0cy90Y2cv
cmlzY3Y2NC90ZXN0LXppY2JvLXVtb2RlLlMNCj4gQEAgLTAsMCArMSw5OCBAQA0KPiArLyoNCj4g
KyAqIFRlc3QgaWYgY2JvIGluc3RydWN0aW9ucyBhcmUgZXhlY3V0YWJsZSB3aXRob3V0IFMgbW9k
ZQ0KPiArICogYXZhaWxhYmxlLsKgIENvZGUgZGVyaXZlZCBmcm9tIHRoZSBHaXRsYWIgNDU5NiB0
ZXN0Y2FzZS4NCj4gKyAqDQo+ICsgKiBDb3B5cmlnaHQgKGMpIFF1YWxjb21tIFRlY2hub2xvZ2ll
cywgSW5jLiBhbmQvb3IgaXRzDQo+IHN1YnNpZGlhcmllcy4NCj4gKyAqIFNQRFgtTGljZW5zZS1J
ZGVudGlmaWVyOiBHUEwtMi4wLW9yLWxhdGVyDQo+ICsgKi8NCj4gKw0KPiArI2RlZmluZSBDU1Jf
TUVOVkNGRyAweDMwYQ0KPiArI2RlZmluZSBNRU5WQ0ZHX0NCwqAgKCgxIDw8IDcpIHwgKDEgPDwg
NikgfCAoMSA8PCA0KSnCoCAvLyBDQlpFIHwNCj4gQ0JDRkUgfCBDQklFPTAxDQo+ICsNCj4gKy5v
cHRpb24gbm9ydmMNCj4gKwkudGV4dA0KPiArCS5nbG9iYWwgX3N0YXJ0DQo+ICsNCj4gK19zdGFy
dDoNCj4gKwlsbGEJdDAsIHRyYXANCj4gKwljc3J3CW10dmVjLCB0MA0KPiArDQo+ICsJLyoNCj4g
KwkgKiBQTVAgZW50cnkgMDogTkFQT1Qgb3ZlciBhbGwgb2YgbWVtb3J5LCBSV1gsIHNvIFUtbW9k
ZQ0KPiArCSAqIGNhbiBmZXRjaCBhbmQgYWNjZXNzIGRhdGEuDQo+ICsJICovDQo+ICsJbGkJdDAs
IC0xDQo+ICsJY3NydwlwbXBhZGRyMCwgdDANCj4gKwlsaQl0MCwgMHgxZg0KPiArCWNzcncJcG1w
Y2ZnMCwgdDANCj4gKw0KPiArCS8qDQo+ICsJICogRW5hYmxlIHRoZSBDQk8gaW5zdHJ1Y3Rpb25z
IGZvciBVLW1vZGUgYW5kIHJlcG9ydCB3aGF0DQo+ICsJICogbWVudmNmZyByZWFkcyBiYWNrLg0K
PiArCSAqLw0KPiArCWxpCXQwLCBNRU5WQ0ZHX0NCDQo+ICsJY3NycwlDU1JfTUVOVkNGRywgdDAN
Cj4gKwljc3JyCXMxLCBDU1JfTUVOVkNGRw0KPiArDQo+ICsJLy8gbXJldCB0byBVLW1vZGUgYXQg
dXNlcl9jb2RlIChNUFAgPSAwKQ0KPiArCWxpCXQwLCAzIDw8IDExDQo+ICsJY3NyYwltc3RhdHVz
LCB0MA0KPiArCWxhCXQwLCB1c2VyX2NvZGUNCj4gKwljc3J3CW1lcGMsIHQwDQo+ICsJbGEJczIs
IGNib19zdGVwDQo+ICsJbXJldA0KPiArDQo+ICt1c2VyX2NvZGU6DQo+ICsJbGHCoAlhMCwgYnVm
ZmVywqDCoMKgwqDCoMKgIC8vIGFkZHJlc3Mgb2YgYnVmZmVyDQo+ICsJbGkJdDEsIDENCj4gKwlz
dwl0MSwgMChzMikNCj4gKwljYm8uemVybwkoYTApDQo+ICsJbGkJdDEsIDINCj4gKwlzdwl0MSwg
MChzMikNCj4gKwljYm8uY2xlYW4JKGEwKQ0KPiArCWxpCXQxLCAzDQo+ICsJc3cJdDEsIDAoczIp
DQo+ICsJY2JvLmZsdXNoCShhMCkNCj4gKwlsaQl0MSwgNA0KPiArCXN3CXQxLCAwKHMyKQ0KPiAr
CWNiby5pbnZhbAkoYTApDQo+ICsJZWNhbGwNCj4gKw0KPiArdHJhcDoNCj4gKwljc3JyIHMzLCBt
Y2F1c2UNCj4gKwlsaSB0MCwgOMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAv
LyBlbnZpcm9ubWVudCBjYWxsIGZyb20gVS1tb2RlDQo+ICsJYm5lIHMzLCB0MCwgX2ZhaWwNCj4g
KwlsaQlhMCwgMA0KPiArCWoJX2V4aXQNCj4gKw0KPiArX2ZhaWw6DQo+ICsJbGkJYTAsIDENCj4g
KwlqCV9leGl0DQo+ICsNCj4gKyMgRXhpdCBjb2RlIGluIGEwDQo+ICtfZXhpdDoNCj4gKwlsbGEJ
YTEsIHNlbWlhcmdzDQo+ICsJbGkJdDAsIDB4MjAwMjYJIyBBRFBfU3RvcHBlZF9BcHBsaWNhdGlv
bkV4aXQNCj4gKwlzZAl0MCwgMChhMSkNCj4gKwlzZAlhMCwgOChhMSkNCj4gKwlsaQlhMCwgMHgy
MAkjIFRBUkdFVF9TWVNfRVhJVF9FWFRFTkRFRA0KPiArDQo+ICsJIyBTZW1paG9zdGluZyBjYWxs
IHNlcXVlbmNlDQo+ICsJLmJhbGlnbgkxNg0KPiArCXNsbGkJemVybywgemVybywgMHgxZg0KPiAr
CWVicmVhaw0KPiArCXNyYWkJemVybywgemVybywgMHg3DQo+ICsJagkuDQo+ICsNCj4gKwkuZGF0
YQ0KPiArDQo+ICsJLmJhbGlnbgk2NA0KPiArY2JvX3N0ZXA6DQo+ICsJLndvcmQgMA0KPiArYnVm
ZmVyOg0KPiArCS5maWxsIDY0LCAxLCAweGE1DQo+ICsNCj4gKwkuYmFsaWduCTE2DQo+ICtzZW1p
YXJnczoNCj4gKwkuc3BhY2UJMTYNCj4gKw0K

