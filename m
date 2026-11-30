Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D673B606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l+UaXTcD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXyzE-00084f-Rp; Mon, 30 Nov 2026 05:51:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <borntraeger@linux.ibm.com>)
 id 1xXyz7-000849-TI; Mon, 30 Nov 2026 05:51:49 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <borntraeger@linux.ibm.com>)
 id 1xXyz5-00083U-Jo; Mon, 30 Nov 2026 05:51:49 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9YZb42799939; Mon, 30 Nov 2026 10:51:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=QHs+yA
 bgSCiIAEImPrQMpAjvU/a4H58wy4kE7JID3BA=; b=l+UaXTcDXjeoRftj4lhFjt
 eqsV+qmAgmCVehKGvdALrHR+BThKMkJMaPBlPKpDW/76mLSjuER23qcXWG8ILqWZ
 ZYuNbwT43j8rb9Iw03+kzSKh1/3Lm9ebXHENLtr5QHM9i+JRPHoXhKuhGM1rcaH4
 h13VYAoNPHPugxLg19h8CnuxUuuuXRbIX8rptHc/0tc8bveWLaMi8DfXlXSD0Q8Z
 gRQKWKUpMPeDD11N7+VuRZKKJRrf5JkyEAZv5ltDwQ9Ydr1rCxD1Qnd9wW31+yNA
 +gi/2CF0AtbqMDiPb1srwXM3KzApofeJcl/M0VLJZhSam6sm1TIWzmrM+YNr9/+w
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5qcrm-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 10:51:43 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9YISO3927112; Mon, 30 Nov 2026 10:51:42 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j899s4r6w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 10:51:42 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6AUApefb6685120
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 30 Nov 2026 10:51:40 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C487B20040;
 Mon, 30 Nov 2026 10:51:40 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5524620049;
 Mon, 30 Nov 2026 10:51:40 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 30 Nov 2026 10:51:40 +0000 (GMT)
Message-ID: <6ee81718-8635-4b06-89d0-6ee50a823978@linux.ibm.com>
Date: Mon, 30 Nov 2026 11:51:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2] block: Restore fast path for non-serialising
 requests
To: Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Cc: hreitz@redhat.com, pbonzini@redhat.com, qemu-s390x@nongnu.org,
 qemu-devel@nongnu.org, qemu-stable@nongnu.org
References: <20261130103501.38910-1-kwolf@redhat.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261130103501.38910-1-kwolf@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: C193izu8DFogTsRNf7YR4Fa754Y4DaT_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX+aCOkRxJmMKP
 /5kn41oGjDx+aZW4KO7jtfDVi8KZ/NA5ycBfJUjZmNWASoW5BPLlm9sj+5qhUAVQb/gV4+C9YYu
 FYQnvTnNa59PTdVpHGkwMSnaUkp3qTE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX5z+KS0YyUll7
 kuygIvUxm2cU98Otg1CyQqEFdL2jGDGWUspaeJeP5LHR5QbVCO0rFo9cgxyLdDKfnAnOLqAER5o
 ILAv+eEiGfVcQJUWKQalgFHeFRuJ1U4qgYR9345NEZSSgtn8AQNXec3hFFLwje2+204/aYWJiGG
 auxcBdZI+WZ50kpxS92qiB8WlYrtpmWjgfPwr3JFgyBllQvZEJPN+qyY0ip3cqpzeILyQ/bd3Am
 NIttAv9upnqUwHF3y0QLrukMn6+JGwSB9Y8ZxAI9jwftc62hj5tENztHkg5DpZQlGTxq05FtDC4
 VsvQZ1gHiMe64AyjGnqjzVkf4dh3aq/18zWlPgUN+vRAeRSbZNRkXVWoAB6qBeEHvp1E8x2DheC
 Y1LTSRhFr98bh0bve1P+E5bOUAINbgXPAESBwRMM4VRLmCxgjDHT/4e744pQt0ihDqy0EytomnK
 Oz53S6IgI4Y5+xlCcmw==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0d553f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=69wJf7TsAAAA:8
 a=VnNF1IyMAAAA:8 a=20KFwNOVAAAA:8 a=6sQwgUMeei-tKa_Td18A:9 a=QEXdDO2ut3YA:10
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: C193izu8DFogTsRNf7YR4Fa754Y4DaT_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300042
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=borntraeger@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Am 30.11.26 um 11:35 schrieb Kevin Wolf:
> Commit 0bd5a1b3d60c added a bdrv_wait_serialising_requests_locked() call
> without the fast path for bs->serialising_in_flight == 0, which was
> present in the bdrv_wait_serialising_requests() it replaced (removed in
> cf4f672c11d6). This causes performance regressions when there are no
> serialising requests in flight: Instead of just comparing the counter,
> this now has to iterate through the whole list of tracked requests.
> 
> Add the fast path back in bdrv_wait_serialising_requests_locked().
> 
> Now that all users of bs->serialising_in_flight hold the mutex, more
> changes could be made (e.g. it doesn't have to be atomic any more, or it
> could be changed to keep a separate list of serialising requests), but
> given how late we're in the release cycle, this is left for another day.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: 0bd5a1b3d60c ('block: Fix corruption from broken RMW atomicity')
> Reported-by: Christian Borntraeger <borntraeger@linux.ibm.com>
> Signed-off-by: Kevin Wolf <kwolf@redhat.com>

if you want you can add

Tested-by: Christian Borntraeger <borntraeger@linux.ibm.com>



> ---
> Paolo had suggested moving the check to bdrv_find_conflicting_request(),
> and while I think this should be semantically equivalent, I decided to
> keep the exact shape of the patch that Christian actually tested to be
> on the safe side.
> 
> For 12.0, I think having a list of serialising requests instead of a
> counter would be the better solution anyway.
> 
>   block/io.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/block/io.c b/block/io.c
> index e4568d4d244..5e2734e540a 100644
> --- a/block/io.c
> +++ b/block/io.c
> @@ -703,6 +703,10 @@ bdrv_wait_serialising_requests_locked(BdrvTrackedRequest *self)
>   {
>       BdrvTrackedRequest *req;
>   
> +    if (!qatomic_read(&self->bs->serialising_in_flight)) {
> +        return;
> +    }
> +
>       while ((req = bdrv_find_conflicting_request(self))) {
>           /*
>            * If this request is the active owner of the data blocks it accesses,


