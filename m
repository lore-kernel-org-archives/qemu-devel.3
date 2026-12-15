Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCD0606A683
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g87/UfiM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSaW-00025L-EH; Tue, 15 Dec 2026 08:29:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bwalk@linux.ibm.com>)
 id 1xdSaS-0001zV-Us
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:29:00 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bwalk@linux.ibm.com>)
 id 1xdSaQ-0002d0-JZ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:29:00 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD0cvs3135567; Tue, 15 Dec 2026 13:28:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=QWqNoxtvSF/xpkfPFiCdEYxGAKXDUJ
 Wcr0yaRxXvfUs=; b=g87/UfiMx6Rf+vkF+MxalgpQOsCuYOAhCz+blbqzROL/0e
 DDh4Ve0hR+cnImyrlkm5jnzFEx/kVAXnBI956czYFjvv04gMxfle/2jEl1rM3vMO
 TZCgGSS707y3lIVISJM74ACNr0ZrIO97NIeoAqMrEO9hjwqlRsdB8FKuy4f+1ole
 UvevFL1pIPsPv6Z6ksQJluJYIkiUGjdIFF8nSXx8WSiVMuAP53hE3fD3YhPQcwL/
 BxLL9h8Ei177P8/LDBmQ4iNYyLXV0I5O/BG7mncdxepfxpIPa0BQTzIdQz1N1vv9
 Pg8vco5SOdtcMrsqGZ41xXTVTjCtRomcfJWxYsLg==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemfhau-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 15 Dec 2026 13:28:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD4dVU1379250; Tue, 15 Dec 2026 13:28:54 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtghbut-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 15 Dec 2026 13:28:53 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BFDSq4e64881126
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 15 Dec 2026 13:28:52 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DEFA558061;
 Tue, 15 Dec 2026 13:28:51 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 930FF58060;
 Tue, 15 Dec 2026 13:28:51 +0000 (GMT)
Received: from localhost (unknown [9.68.11.134])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 15 Dec 2026 13:28:51 +0000 (GMT)
Date: Tue, 15 Dec 2026 14:28:50 +0100
From: Bjoern Walk <bwalk@linux.ibm.com>
To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>
Cc: qemu-devel@nongnu.org, Steffen Eiden <seiden@linux.ibm.com>,
 Andreas Grapentin <gra@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 "open list:Overall KVM CPUs" <kvm@vger.kernel.org>
Subject: Re: [RFC Patch 2/8] kvm: Add header dependency in system/kvm.h
 explicitly
Message-ID: <20261215132844.GA66580@inux.ibm.com>
Mail-Followup-To: Alex =?iso-8859-1?Q?Benn=E9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org, Steffen Eiden <seiden@linux.ibm.com>,
 Andreas Grapentin <gra@linux.ibm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "open list:Overall KVM CPUs" <kvm@vger.kernel.org>
References: <20261109171036.3806884-1-bwalk@linux.ibm.com>
 <20261109171036.3806884-3-bwalk@linux.ibm.com>
 <875wwuiumv.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="SUhV9RKu8WSaIACE"
Content-Disposition: inline
In-Reply-To: <875wwuiumv.fsf@draig.linaro.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX94YD4Mkdwsp6
 w5K5V/RN9ec0GQkZ1GGF0nWlPTc3ChxpkwxOeozsRQTt3vmzhNxu5Gb0rDdD+poCQbrh9qQzk4B
 YMYkM5inVCHlvPFG2Tr5g3WdVN2zPxQ=
X-Proofpoint-GUID: _eCRwhBObr1xl_0bKwrIrI94uUbMcGMB
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b214096 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=KKAkSRfTAAAA:8 a=VnNF1IyMAAAA:8
 a=5M6QSSPz9rUKT_Y5kJAA:9 a=wPNLvfGTeEIA:10 a=1uHT5FaMBuQJB5W1sg4A:9
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: _eCRwhBObr1xl_0bKwrIrI94uUbMcGMB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX9P5NTqW4mhc+
 +RWjcBCALPfeBXT3BAcXbg8y3d//cOsjjTzULMeBQa1KcKQ2eF0I7pY3MT96vCw7xpnXfxZ5L19
 um2t0hH6ujcNS/S5yrduQIHdEvC2M21Zf3MZ2LGONKP1CdtyAzWulM55J+xwV0ZXNn7FwtbjCsM
 T0rLBrR7rn4ui+XGGnrbwZTV+VaaZmPVBE+Yk6Kzlg9PrOrOzbaK9OaJPSE2iFY4daYTSncnXLM
 6MTe4D8VfblGv6EXL2SbX7R+Zwsr3oZhuqFN3mgm55oXe7LnVdJfbd2XewsnzctFZIpgZm7QjTQ
 GziN4wBUOD4DRKopdc/IfxXlfa35H+sABnlMZ14pRwIYhAT2b9Hr2lhJUJ6Uza/ee0SyEp7AcDT
 GAxwo4xmB0+v1KG63SDtxDrHaCpyfGaJDfzosLnqMFgDm7CW64UVLZ2Up/MR5uEaBHzDWxkuEKC
 0UUorNaLbzgTfLspujw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150051
Received-SPF: pass client-ip=148.163.156.1; envelope-from=bwalk@linux.ibm.com;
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--SUhV9RKu8WSaIACE
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Alex Benn=E9e <alex.bennee@linaro.org> [2026-12-15, 12:41PM +0000]:
> Bjoern Walk <bwalk@linux.ibm.com> writes:
>=20
> > The target-specific code in system/kvm.h requires definitions from
> > hw/core/cpu.h (technichally exec/vaddr.h for `vaddr` and qemu/queue.h
> > for QTAILQ_ENTRY).
>=20
> "technically"

Thanks.

> but this does raise an interesting question of why not include the vaddr
> and queue deps in directly? Looking at hw/core/cpu.h I can see there are
> some stale includes there and I worry about including cpu.h for side-effe=
cts
> even if its unlikely the vaddr and QTAILQ requirements would get
> dropped.

I agree. There were some side issues when trying that and I just took
the lazy approach to get the RFC out.

I will tighten the includes in the next version.

--SUhV9RKu8WSaIACE
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iMMEABYKAGsWIQSI0ogRa/W/X72RGmb1TY03qWm4PQUCayFAjBsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMiwwLDMxFIAAAAAAFQATcGthLWFkZHJlc3NAZ251cGcub3Jn
YndhbGtAbGludXguaWJtLmNvbQAKCRD1TY03qWm4Pf6MAQCRHCOOrLAfrUHUfs80
cxGTiydFe9TCYfbM4ZSDAVCqkAD+O1X1VRuVeJCFAbdLd2EoFpr7pcPncNP+R3ui
NWo80wQ=
=7+W/
-----END PGP SIGNATURE-----

--SUhV9RKu8WSaIACE--


