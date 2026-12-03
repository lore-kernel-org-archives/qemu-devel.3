Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F757606A68A
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VsQ15bfd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ73l-0003Mr-UV; Thu, 03 Dec 2026 08:41:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gautam@linux.ibm.com>)
 id 1xZ73k-0003Mb-2D; Thu, 03 Dec 2026 08:41:16 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gautam@linux.ibm.com>)
 id 1xZ73i-0005m9-EM; Thu, 03 Dec 2026 08:41:15 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3DYYsO3668854; Thu, 3 Dec 2026 13:41:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=cEgevx
 SoubmcOxOlklTGUfR1ci8BxTVD6xGJcU46Q/I=; b=VsQ15bfdYL+SKWedFvdU06
 VNIly/+npqoArxXV37c8NMVkeFPzPJ4d0hDYABAZvqOoHycnDVYN+34YNcS1ObWC
 aFHWZdoebjCI0Cd7O3CiR9oy6smddQpbaOBRavHUdRd2/gXfZdGLbT3FgWSAF1W5
 LXYyLXxGpjz+0Jfj5r+6x2NoxjdY4yMudzCvY1P7NqSYxklSKbeeR6373cVrOw2i
 k/5EloUlalTZYLY/dRowGGh5P5pU3poIdrUseUMgY3hrfILm2PWlPKsfQepsmWBW
 rZEG3wZhCKHdsKso1/zDk1kDDhezoU548GT5WVx+vMkg5S9AO3Z5DGmf3kH5uN5w
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf476ru-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 13:41:10 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3DJQO1605176; Thu, 3 Dec 2026 13:41:09 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h98ebt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 13:41:09 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B3Df8Pb31130254
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 3 Dec 2026 13:41:08 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1D74458056;
 Thu,  3 Dec 2026 13:41:08 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 562F458052;
 Thu,  3 Dec 2026 13:41:05 +0000 (GMT)
Received: from li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com (unknown
 [9.123.6.5]) by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Thu,  3 Dec 2026 13:41:05 +0000 (GMT)
Date: Thu, 3 Dec 2026 19:10:59 +0530
From: Gautam Menghani <gautam@linux.ibm.com>
To: Chinmay Rath <rathc@linux.ibm.com>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, harshpb@linux.ibm.com,
 philmd@oss.qualcomm.com, pbonzini@redhat.com, fam@euphon.net
Subject: Re: [PATCH] hw/scsi: send error response when descriptor validation
 fails
Message-ID: <axFxPAszti2h5Ms6@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
References: <20261126075213.364201-1-rathc@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261126075213.364201-1-rathc@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX7G9C+qXrDZiA
 3BVJbac6WnF+pWge0PN9iLoqVOopTHi+TwArubMdwpl6rfJeDV02bFX3+gQ88aHb7MKKiUaIUKy
 XstLBgwz7+lUcOC0vifXokQNEsFuH44=
X-Proofpoint-ORIG-GUID: -ly1Twed2l2ANJDX8PV50NyVqCfe7eBG
X-Proofpoint-GUID: -ly1Twed2l2ANJDX8PV50NyVqCfe7eBG
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b117176 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=EUspDBNiAAAA:8
 a=VnNF1IyMAAAA:8 a=SphHhSz9ClhKDVW2yJ8A:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX6jzF92cqfdkX
 4BaaLiB6J+tT4SvT8f1ch4yUPbc/IiOAc2zIrhIsDMJWbqaiQRrkE2e/5ZFrloG8H3PtcTwQTEN
 ff/Fco07JGL1fLn0G9S03Nq5UBXPdbo53tkOxuH+aox+xOX8B8EvFuv1T13cWf5UuBEPlbAnA8o
 vHZunpewDApQwq+/k9eH75GvW0AaXA2PDkLW6Sn5JzDL2m5gs3FoR+qzwSyRpMbbQSPYu0DNvHH
 eFst0eC7ZzTbFNC3Wc8mYqZNhCpBxJbsQv4NUYJbzbRhc2U3cr2y2AO7EF1BPlAc8Ax/JMont5M
 V2HiJ/nFHYXBHzVg4e0br1iVfoE7XwhrU4na9L6DiXDc/BlFi2MXygUAYTUoBt8D8eAmOY+ux1T
 BvOBzOA6mO3LAdGYtVTTgiu9oJU6c/AO49qt+E/MCxZnfRWZZ7N96xCJ5yZzxUvSuLJGsj8n2UV
 V6U4Gm7S8ORaoS8YzuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054
Received-SPF: pass client-ip=148.163.156.1; envelope-from=gautam@linux.ibm.com;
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 01:21:48PM +0530, Chinmay Rath wrote:
> Commit 8a91c8327c (hw/scsi: validate IU buffer bounds in vscsi_preprocess_desc())
> made vscsi_queue_cmd() cancel the request when vscsi_preprocess_desc()
> fails. However, scsi_req_cancel() does not send an SRP response by
> itself. That is to be sent from vscsi_request_cancelled(), only when
> req->dma_error is set, which was missed in the above mentioned commit.
> 
> Fixing that in this commit, preventing the guest from hanging until
> timeout.
> 
> Fixes: 8a91c8327cc8 ("hw/scsi: validate IU buffer bounds in vscsi_preprocess_desc()")
> Suggested-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> Signed-off-by: Chinmay Rath <rathc@linux.ibm.com>
> ---
>  hw/scsi/spapr_vscsi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/hw/scsi/spapr_vscsi.c b/hw/scsi/spapr_vscsi.c
> index 1283590844..466f6d99e6 100644
> --- a/hw/scsi/spapr_vscsi.c
> +++ b/hw/scsi/spapr_vscsi.c
> @@ -854,6 +854,7 @@ static int vscsi_queue_cmd(VSCSIState *s, vscsi_req *req)
>  
>          /* Preprocess RDMA descriptors */
>          if (vscsi_preprocess_desc(req) < 0) {
> +            req->dma_error = true;
>              scsi_req_cancel(req->sreq);
>              return 1;
>          }
> -- 
> 2.56.1
> 

LGTM,
Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>


