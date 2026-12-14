Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7A4606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WFH2mzfa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdANV-0005l8-36; Mon, 14 Dec 2026 13:02:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gra@linux.ibm.com>) id 1xdANF-0005i8-VN
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 13:02:11 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gra@linux.ibm.com>) id 1xdANC-0003ok-Gb
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 13:02:09 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGUF6I860048; Mon, 14 Dec 2026 18:01:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Z9kR83
 NW8wmBCwWg/eO+qoZSBhuG8vCf7RRLbflvaXE=; b=WFH2mzfaGUi7WOpt+MqFGR
 K4A4L2g3Mw+/DI17KB+6HIPflklCZVvAyvsygzx4t26ZYQhvu6SjR83THYBWQtdE
 PfTNxYtaxqFcqYmz6+UnmQFTjFxM7yFJDY6WlAroRT5A+kr5f8p3+kGfFKVAdUWh
 gFob3HiU1y7e+ozFlp7wTYHsqsG9u0SidXG/FbAN5pN0umifDepr78mA4MfPB6YB
 RhqTzFE6kn7ur74MGz/zTmAgFCoGPvdvSRMZ7g9sdqv4Pq9COtf79gZFuIT+kQfd
 gPGQSIaC5Not/O7uRennYH9r+OXI2LlHS3F73gqwztgK4/itRxqnis0g/NyVtAiA
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfj8aq-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 18:01:59 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGJGo32587753; Mon, 14 Dec 2026 18:01:58 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjp1tr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 18:01:58 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BEI1vWL11993770
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 14 Dec 2026 18:01:57 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 79AD25805F;
 Mon, 14 Dec 2026 18:01:57 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1655958059;
 Mon, 14 Dec 2026 18:01:57 +0000 (GMT)
Received: from localhost (unknown [9.111.78.151])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 14 Dec 2026 18:01:56 +0000 (GMT)
Date: Mon, 14 Dec 2026 19:01:56 +0100
From: Andreas Grapentin <gra@linux.ibm.com>
To: Alex =?utf-8?Q?Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: Bjoern Walk <bwalk@linux.ibm.com>, qemu-devel@nongnu.org,
 Steffen Eiden <seiden@linux.ibm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: Re: [RFC Patch 1/8] hw/hyperv: Move hyperv.c to specific_ss
Message-ID: <ayAtSDAQt7VDFSuS@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
References: <20261109171036.3806884-1-bwalk@linux.ibm.com>
 <20261109171036.3806884-2-bwalk@linux.ibm.com>
 <87pkv3iwwh.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87pkv3iwwh.fsf@draig.linaro.org>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: os76Rx7ByQN9xG0h6MwM-_II6-kqlVTf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MSBTYWx0ZWRfXxGj17FUpvRH6
 Mw+FAF/z+WI/7pasxx7GflElf6tkFgArbIwuJa1+a4Kle6Jkn3RV/j5y3uAtbNQrXLr7EX2lwNW
 xJcL5spG6Yg9iDlNhgtidtjX52xH/JY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MSBTYWx0ZWRfX+o6iAUy6BDLD
 /6CCmyoCKzI4oE8RHYl403SLwCc284DS3OFzOBJGnfE2eQkdXNJVsxp4qcWf6Axw/woInhdTaJV
 swoG2o8CSwAIRbZeqgMa4sYENGlkFWsBNWgU3iRRVwNy588UfwbYewgEWuguJPdf+1IRSi4j1N6
 3iwljFF07NdDGGdJlYK3XbUtmwoLGQeBjw6BDlE31EDTP5TdSVes8gGgfQUAony6eU9NFIuT8NH
 tP/vBxebdr2qfvnNquf6cKAWyyyG8vHhJ1MxY8nPxXT6JYtMlPvsq/hKhaVkTKGvYTbN6KYhSf/
 Eaq79hwgXf2cjvDQaKUpCU67EB8q5mt7Gli01WRGysYDjx+oVrpdzeqzDgBwNw7xO5yII3ZM4w3
 GTaLUWn0wwocQaTnPzlc2jS3JT9MvfFMDXxzQkolzO4INPoAXtKAWvjCc5gg42EcWhQNzEY9sLz
 ZUSd70RYQqFHfOjbu8Q==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b202f17 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=JRUqDWJ-qtGUBcnMR-QA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
X-Proofpoint-GUID: os76Rx7ByQN9xG0h6MwM-_II6-kqlVTf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140071
Received-SPF: pass client-ip=148.163.158.5; envelope-from=gra@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Dec 14 26, Alex Bennée wrote:
> Bjoern Walk <bwalk@linux.ibm.com> writes:
> 
> > hyperv_set_event_flag_handler() uses a symbol
> > (KVM_HYPERV_EVENTFD_DEASSIGN) from the architecture-specific KVM UAPI
> > header file and therefore is target-dependent code.
> >
> > Move this file to the target-dependent sourceset specific_ss.
> >
> > Signed-off-by: Bjoern Walk <bwalk@linux.ibm.com>
> > ---
> >  hw/hyperv/meson.build | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/hw/hyperv/meson.build b/hw/hyperv/meson.build
> > index d1cf781f..ef5a596c 100644
> > --- a/hw/hyperv/meson.build
> > +++ b/hw/hyperv/meson.build
> > @@ -1,4 +1,4 @@
> > -system_ss.add(when: 'CONFIG_HYPERV', if_true: files('hyperv.c'))
> > +specific_ss.add(when: 'CONFIG_HYPERV', if_true: files('hyperv.c'))
> >  system_ss.add(when: 'CONFIG_HYPERV_TESTDEV', if_true: files('hyperv_testdev.c'))
> >  system_ss.add(when: 'CONFIG_VMBUS', if_true: files('vmbus.c'))
> >  system_ss.add(when: 'CONFIG_SYNDBG', if_true: files('syndbg.c'))
> 
> It's a little unclear if this should ever be shared with the Arm
> version as this is only driven from Kconfig symbols. Mohamed?

This change is not about sharing with ARM at all. instead, it is a
fallout from hyperv.c using symbols defined in asm-x86/kvm.h, which
would become unavailable to compilation units in system_ss through later
patches in this series, which limit includes of the arch-specific
headers strictly to compilation units that are arch dependent.

Best,
-A

