Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2C5606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 28 Nov 2026 15:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Dl11UlYr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXK81-0008NJ-QJ; Sat, 28 Nov 2026 10:14:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xXK7y-0008Kw-VS; Sat, 28 Nov 2026 10:14:15 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amachhiw@linux.ibm.com>)
 id 1xXK7w-0001rj-UD; Sat, 28 Nov 2026 10:14:14 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ASD0a511772079; Sat, 28 Nov 2026 15:14:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=jJA4bc+a9JOAi0IaPAAxqNjLQDOMcX
 kvnWvTn418H+E=; b=Dl11UlYryPsoXxi2XuHjB3fB6inwor3US4gLseMShkrjbi
 fPxIfuMTF7SpaGnf1pGikZbAfalnoX7FO55dKALWS9b349yx1LjbBNXhoqSI/0Vm
 J/gvFmLlnrQekuXuaMlkIBUY0gipB0QlgzGvfbqAsmwoOFlZ3Cs1h1tEzrdK4VIh
 R5u3UYffvWZZXhPGSbQ/SqWEYUCDgjkonvcJDy0J3m82UKSIHeHjKfMOaiHvIUPw
 JVJ7BfF5/GDrRi6+Dn4tze7HPWNxklr/Wpaf6lWJpDRzAc9C4PNMjmBYCvSq8Gp5
 UXPaJgSh6qo0YdMifa9adyeb0UbHhR8humpHnfEQ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mck1shh-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Sat, 28 Nov 2026 15:14:06 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ASAJP1X2144283; Sat, 28 Nov 2026 15:14:05 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j6mjg82np-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sat, 28 Nov 2026 15:14:05 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6ASFE1V247579458
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sat, 28 Nov 2026 15:14:01 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B0D5A2004B;
 Sat, 28 Nov 2026 15:14:01 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9807C20043;
 Sat, 28 Nov 2026 15:13:59 +0000 (GMT)
Received: from fedora (unknown [9.5.7.39])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Sat, 28 Nov 2026 15:13:59 +0000 (GMT)
Date: Sat, 28 Nov 2026 20:52:32 +0530
From: Amit Machhiwal <amachhiw@linux.ibm.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 Laurent Vivier <laurent@vivier.eu>, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-block@nongnu.org,
 qemu-ppc@nongnu.org
Subject: Re: [PATCH for-11.2 2/3] hw/nvram/spapr_nvram: register VM change
 state handler once
Message-ID: <20261128203400.cf61ceb1-90-amachhiw@linux.ibm.com>
Mail-Followup-To: Peter Maydell <peter.maydell@linaro.org>, 
 qemu-devel@nongnu.org, 
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 Laurent Vivier <laurent@vivier.eu>, Nicholas Piggin <npiggin@gmail.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-block@nongnu.org,
 qemu-ppc@nongnu.org
References: <20261127144439.627586-1-peter.maydell@linaro.org>
 <20261127144439.627586-3-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127144439.627586-3-peter.maydell@linaro.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA2MCBTYWx0ZWRfX0Vwfpzk3kuLg
 n9O0J0y83P9xQMYzxoxiSvqxVNtDj6z/XRK8cXzcBT8n73BdWJmnb36U80szX2em0/+jBRTG49r
 jN7UuCft4HkJvf2V/0dGFu52xZx8mM0=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0aefbe cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=69wJf7TsAAAA:8
 a=KKAkSRfTAAAA:8 a=VnNF1IyMAAAA:8 a=gyYdPl7RQml71vxHTZIA:9 a=CjuIK1q_8ugA:10
 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA2MCBTYWx0ZWRfXzfEUBoH9GeJw
 GWoEp6m49H1V3pvwclh4cIcu2YFKXyDqpj7pgsCKKSnKT3jHP8oyOSh+FwDqXwDen+VUvqZPmOZ
 gnych77CVa8vS+wadCtfdW5MjGK4tWNDO9y5MH/qULjrDIGbSyckMtWrcZHdG9graYI3FX9z/Op
 2kR1zE2rnkR/udOGBRVhPXKx4fwJ4kTQZFF2iX0t+zJJNg3uaAgZvWX0W1/UEe/M/ElDTzfV8W0
 9EGFFxkC6Z19SYuj07WLvWFkkBHffqEiySRw+pZg+UcI5kjDh1jMj6CWNcGwqZplHc4ooWpE8mO
 CaioGmEOy/j+7i1TxacC/tXbLTJRuaQCKCBzlwdfjMLbIo0hdpxRBposbUEjYcxBi8eJwO85l2X
 OXW63BeZ6GZS/QYwsOovgf0zpV3Mh1gGM7PnGbyncjXC3ktjZnn2EDMwZT+n3abvnywTrXbQ0cq
 vCw2cgLs4f71vv0x+BA==
X-Proofpoint-GUID: 6QICHgf_0kM6BYB2bEVOwy7bmls5uUVw
X-Proofpoint-ORIG-GUID: UmOcY0ZuAVce7xxjG1UtdrD-Xz9sCMUO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1011 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611280060
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=amachhiw@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter,

On 2026/11/27 02:44 PM, Peter Maydell wrote:
> In the spapr_nvram post-load function we register a VM change state
> handler callback, which is a one-shot (it deletes itself when run).
> 
> However, loading twice before the VM resumes means the post_load hook
> adds the handler again, overwriting the old nvram->vmstate.  This can
> result in a use-after-free on resume because the first-registered
> callback does not delete itself (which is permitted) but the
> second-registered callback (which is not).

I traced through this and it makes sense.  Two post_loads before resume (e.g.
'loadvm' twice on a paused guest) give a list [A, B] with nvram->vmstate == B.
On resume vm_state_notify() runs A with B already saved as 'next' by
QTAILQ_FOREACH_SAFE.  A's postload_update_cb() then frees nvram->vmstate, which
is B, so the loop walks into freed memory.  A also stays registered and writes
again on every later resume.

It might help future readers to say this explicitly in the commit message, since
"does not delete itself (which is permitted)" is a bit terse.  Something like:

  "... the first callback then deletes the second entry via nvram->vmstate while
  vm_state_notify() still holds it as 'next'."

Not a blocker though.

> 
> Follow the pattern used by vapic.c and only register the callback
> if it has not already been registered.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: cf472f48d57a533c ("spapr: fix spapr-nvram migration")
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>  hw/nvram/spapr_nvram.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/nvram/spapr_nvram.c b/hw/nvram/spapr_nvram.c
> index b0f9fe8633f..0b85412e3e8 100644
> --- a/hw/nvram/spapr_nvram.c
> +++ b/hw/nvram/spapr_nvram.c
> @@ -233,7 +233,7 @@ static int spapr_nvram_post_load(void *opaque, int version_id)
>  {
>      SpaprNvram *nvram = VIO_SPAPR_NVRAM(opaque);
>  
> -    if (nvram->blk) {
> +    if (nvram->blk && !nvram->vmstate) {

This looks correct to me.  nvram->vmstate starts NULL and postload_update_cb()
resets it to NULL after deleting the entry, so it works as an "already
registered" flag.  Skipping the second registration loses nothing: on each load
spapr_nvram_pre_load() frees nvram->buf and the vmstate core
(VMSTATE_VBUFFER_ALLOC_UINT32) allocates a new one while loading the fields, and
the callback reads nvram->buf/size when it fires (not when it is registered), so
the single handler writes the data from the latest load.  It also matches the
vapic.c pattern (if (!s->vmsentry)).

Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>

Thanks,
Amit

