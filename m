Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40648606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 06:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JH8BvJY3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeRsp-0000XO-5z; Fri, 18 Dec 2026 01:56:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sbhat@linux.ibm.com>)
 id 1xeRsm-0000Ww-R6; Fri, 18 Dec 2026 01:56:00 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sbhat@linux.ibm.com>)
 id 1xeRsk-0003OF-FG; Fri, 18 Dec 2026 01:56:00 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI61Td9649049; Fri, 18 Dec 2026 06:55:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=gXZbfu
 Pwx+IeslYI47yxOPBQl1S4Uq0FxG9skGDedjU=; b=JH8BvJY3TktawHNACjyp7z
 +4KKmvIQdhVNag1e1wnAScTTLsLusGLFWvH9CREC7ovzsTSvtfwF2G4wZmiM9abl
 X5Y69Ekset0UTzL/D9tIH7Tfr0F+3cJ3CRYG1ChtmRKJv7dZx6B763zvLo/KioQx
 8dTrXn0H84MkPWTOxze6LcLTx1rsrRb23uuSEzZLwaCWQqEilFaIdjGozdbG8F6F
 dqcgYPZSpk8NgDd/xObS2FyRuy+T5RB/095l33M435vkkQ9BQeBNIlAvamr0gx6T
 XEpg5Ixgj5z5YLGFtDEv61T/irfL9LMqf9YS2bxEjscDD3u7OD6Z8FayYVQHQA7Q
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jmy6u85uh-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:55:54 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI3nVN03601548; Fri, 18 Dec 2026 06:55:53 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmbh04dyg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:55:53 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BI6tpqR26870316
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 18 Dec 2026 06:55:52 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DF0165805C;
 Fri, 18 Dec 2026 06:55:51 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 731D95805B;
 Fri, 18 Dec 2026 06:55:47 +0000 (GMT)
Received: from [9.123.8.118] (unknown [9.123.8.118])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 18 Dec 2026 06:55:47 +0000 (GMT)
Message-ID: <ea2a1c05-8a6b-4886-be0c-b2745cf8f1d6@linux.ibm.com>
Date: Fri, 18 Dec 2026 12:25:45 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/2] ppc/spapr: Fix MSI-X shadow and BAR mmap handling
 during EEH PE reset
To: Narayana Murty N <nnmlinux@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, mahesh@linux.ibm.com, sourabhjain@linux.ibm.com,
 adityag@linux.ibm.com, npiggin@gmail.com, harshpb@linux.ibm.com,
 alex@shazbot.org, =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261215131248.80076-1-nnmlinux@linux.ibm.com>
Content-Language: en-US
From: Shivaprasad G Bhat <sbhat@linux.ibm.com>
In-Reply-To: <20261215131248.80076-1-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNSBTYWx0ZWRfX2FsjCbz69+3H
 EvbSE2tLu+cVfviiug03WOiGHV/WWtn4sorAIfmCxTdRyt5L4lZthWTaWR0dfkoN38OsP0byUNg
 /kizHGmQRDN1+ehoPDzHKzkZ5Mmgs3+al9lWcZrvsF9rMMt5NxOjEnh/4MWFpc1cs9hGYhL8dnr
 ivlrX4NvjvRvPOSnZsYcrMtajkyuyVJNkU505173MtioTMF4jG6wUEWNcnbapu0VjwNsyQB6GmK
 fRPYj61cfwrMhVxNGpKcqkhz7RLB5HqpEnmcdJRGHg6ZkuVmiVQFGy9SVokbLAjW88z4okiCD/+
 4Ov6aibNkqS/mR3PXAMCiM3fPcVlYsrkqvKeW0zh+iG167o2kkmhbj5YSxoijJpP9na9ZYtKrLV
 rX9nwyd4i+HP+MX1sF2YS/4pawaCFTMyEwRWC64TnC6mO15Q9wdSwjSGdFvwWaI4FSGpyRa9PKH
 fU60neSO64UvPHUPUoQ==
X-Proofpoint-ORIG-GUID: vcDtAxk9It2I82t5PIGPGGYF6vzpjb-w
X-Authority-Analysis: v=2.4 cv=WsG+otfv c=1 sm=1 tr=0 ts=6b24d8fa cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=CwDImwLgPV7SCQ7iNiwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 11MPnUHDShEmGAXegAlLQbP3P_n1Mwvc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNSBTYWx0ZWRfXxMcgnyRj/sCR
 se3osesZZ1bAz4N8Tx8cu/lEs/Uv45m+bQyjqLsIeuNzXHxxTWDxtELQT1Spym21F1UsK6MwvSp
 iOHwMlHE3Qrg/CNQrzHV/8mYq0O2g9A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 spamscore=0 priorityscore=1501 suspectscore=0
 bulkscore=0 impostorscore=0 clxscore=1011 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180025
Received-SPF: pass client-ip=148.163.156.1; envelope-from=sbhat@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 6:42 PM, Narayana Murty N wrote:
> Enhanced Error Handling (EEH) is an existing POWER platform feature
> for detecting, isolating and recovering from PCI errors. EEH operates
> at the Partitionable Endpoint (PE) level, where a PE represents an
> isolation domain that may contain one or more PCI devices or functions.
> 
> Unlike PCIe AER, which provides standardized PCIe error reporting,
> EEH provides platform-specific error isolation and recovery through
> firmware interfaces, RTAS on pSeries and OPAL on PowerNV.
> 
> For VFIO passthrough devices in a pSeries guest, the guest EEH
> subsystem drives recovery through RTAS (Run-Time Abstraction Services)
> calls. QEMU implements these RTAS services and forwards the recovery
> requests to the host through the existing VFIO EEH PE operations.
> The guest device driver participates in recovery through the standard
> PCI error recovery callbacks.
> 
> The Linux EEH documentation [1], PCI error recovery documentation [2]
> and QEMU sPAPR documentation [3][4] provide further details.
> 
> This series addresses two issues in the existing sPAPR VFIO EEH
> recovery path.
> 
> 1. MSI-X shadow preservation:
> 
> On pSeries, QEMU maintains the MSI-X messages programmed through
> the ibm,change-msi RTAS call in its software shadow.
> 
> The existing EEH pre-reset path calls msix_reset(), which clears
> this state. Since the guest EEH recovery sequence does not necessarily
> reissue ibm,change-msi, the MSI-X message address and data required
> for interrupt restoration may be lost.
> 
> Preserve the MSI-X shadow by clearing only MSI-X Enable through the
> normal PCI configuration-write path.
> 
> 2. BAR mmap handling across PE reset:
> 
> For devices where the MSI-X table is excluded from direct mmap,
> the BAR can be split into multiple mmap-backed subregions.
> 
> Testing with a VFIO-passed-through BCM5719 device showed that
> restoring direct BAR mmap access after VFIO_EEH_PE_CONFIGURE could
> leave the device inaccessible again during guest driver resume,
> while keeping BAR accesses on the VFIO region read/write path
> allowed recovery to complete.
> 
> The previous revision disabled these mmap subregions persistently,
> but retained the underlying host mappings.
> 
> Following Cédric's review, this revision releases the existing
> BAR mappings instead of retaining them in a disabled state.
> The VFIO region read/write path remains available, subject to
> the device's recovery state.
> 
> Direct BAR mmap access remains blocked for the lifetime of the
> VFIO device object, as a safe mechanism for re-establishing the
> mappings following EEH recovery has not yet been established.
> 
> Relationship with generic VFIO PCI error recovery:
> 
> Shameer's proposed VFIO PCI error recovery framework [5][6] introduces
> host-driven PCI error recovery and recovery state notification to
> userspace.
> 
> The existing sPAPR EEH mechanism already provides platform-specific
> error isolation and guest-driven recovery through VFIO EEH PE
> operations and RTAS interfaces.
> 
> The subsequent RFC v3 [7] also excludes EEH-enabled configurations
> because their recovery callbacks do not provide the locking guarantees
> required by the proposed recovery implementation.
> 
> This series is therefore intended to fix MSI-X shadow and BAR mapping
> handling within the existing sPAPR EEH recovery path, rather than
> introduce another PCI error recovery mechanism.
> 
> Patch organization:
> 
> Patch 1 provides a generic VFIO helper to release and persistently
> block direct BAR mappings.
> 
> Patch 2 uses this helper in the existing sPAPR EEH pre-reset path
> and preserves the MSI-X software shadow.
> 
> Testing:
> 
> The series was tested on both pSeries and PowerNV platforms with
> VFIO-passed-through PCI devices in QEMU/KVM pSeries guests.
> 
> 1. pSeries (POWER10)
> 
>     Host platform: pSeries LPAR
>     Processor: POWER10 (architected)
>     Guest platform: pSeries
>     PCI device: Broadcom BCM5719 Ethernet controller
>     Guest driver: tg3
> 
> Without the fixes, EEH recovery reports success for the passed-through
> BCM5719 device, but the network interface fails to recover its link:
> 
> <snip>
>      EEH: Beginning: 'resume'
>      PCI 0001:00:01.0#0001: EEH: Invoking tg3->resume()
>      PCI 0001:00:01.0#0001: EEH: tg3 driver reports: 'none'
>      EEH: Finished:'resume'
>      EEH: Recovery successful.
> # ethtool enP1p0s1 | grep Link
>          Link detected: no
> </snip>
> 
> With the series applied, EEH recovery completes and the network
> link is restored:
> 
> <snip>
>      EEH: Beginning: 'resume'
>      PCI 0001:00:01.0#0001: EEH: Invoking tg3->resume()
>      PCI 0001:00:01.0#0001: EEH: tg3 driver reports: 'none'
>      EEH: Finished:'resume'
>      EEH: Recovery successful.
>      tg3 0001:00:01.0 enP1p0s1: Link is up at 1000 Mbps, full duplex
>      tg3 0001:00:01.0 enP1p0s1: Flow control is on for TX and on for RX
> # ethtool enP1p0s1 | grep Link
>          Link detected: yes
> </snip>
> 
> 2. PowerNV
> 
>     Host platform: PowerNV (POWER9)
>     Guest platform: pSeries
>     PCI device: VFIO-passed-through NVMe controller
>     Guest driver: nvme
> 
> An EEH error was injected on the host for the passed-through NVMe
> device. The error was detected and recovery completed successfully.
> Following recovery, the guest was able to resume filesystem mount
> operations and successfully unmount the filesystem.
> 

I see the patches recover the nvme card at L2 level running on both
pSeries and PowerNV after EEH.

Tested-by: Shivaprasad G Bhat <sbhat@linux.ibm.com>

Thanks,
Shivaprasad


