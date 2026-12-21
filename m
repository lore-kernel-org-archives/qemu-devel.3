Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133F5606A335
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I96o3WIK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfYbu-0007Nz-5X; Mon, 21 Dec 2026 03:19:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfYbk-0007NO-Jf; Mon, 21 Dec 2026 03:19:02 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfYbh-0004u3-G5; Mon, 21 Dec 2026 03:18:59 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL80LAv3876848; Mon, 21 Dec 2026 08:18:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=eus+5S
 ckjARwVT0dw192JwnpsBZlTSTFQ6X81jgONWo=; b=I96o3WIKa0B6W/LnlDx7L5
 GvPtkC9r1evG4c7WKFzo6YbFYPgkRRQsLdSq8i3rFMMHkBxvf65cfWoepEPNOw8S
 xs2rCCkYzBUAztLDSdaVZYgR2nNz+Soxp/xabw3sMlz1xQ3p0ne/m1nPippC2oXl
 azwVo5DZwwufmK8rxm+f8loktHGnuXXULPvWOYFCVVWZf6h2WtcLaC5KmDoF7UVC
 6nKR/4JavQ3aXjQ7c2HRYQUweB6jZDrKRhXEYXIo8l4B5UZxPD1wbP4NrtchgeUw
 Vvn84vwmtqFmLv6OX4V0EuaESDhPLpbpL44JSSdZenqIz8fjFIRsCw24FrA2wg1Q
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfmwwx-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 08:18:55 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7oNn9025545; Mon, 21 Dec 2026 08:18:54 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rguxa3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 08:18:54 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BL8IrOW29491890
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 08:18:53 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 00B235803F;
 Mon, 21 Dec 2026 08:18:53 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 494D85805A;
 Mon, 21 Dec 2026 08:18:50 +0000 (GMT)
Received: from [9.123.0.66] (unknown [9.123.0.66])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Dec 2026 08:18:49 +0000 (GMT)
Message-ID: <8a58e6c3-f990-4b7c-8eff-62234f5c6440@linux.ibm.com>
Date: Mon, 21 Dec 2026 13:48:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] hw/intc/spapr_xive: Reject TIMA accesses without a vCPU
To: Gautam Menghani <gautam@linux.ibm.com>
Cc: Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
References: <20261221045422.2688-1-nnmlinux@linux.ibm.com>
 <ayjbwkvd2To4ig-t@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <ayjbwkvd2To4ig-t@li-fbf77acc-29ba-11b2-a85c-e8e934f50a46.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: qzAsbgdR_9UiNlJUUbYTSeyOp-XA7ST0
X-Proofpoint-GUID: _DHbB9Ak3ckNc7WV9MYlNH0HwFXbxAPn
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b28e0ef cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=p0WdMEafAAAA:8
 a=VnNF1IyMAAAA:8 a=hb_L-q6kE7r_4O419wMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX7tMn44dqwYvO
 qoU0dFRFuq145pNwCipc374CECFj0uDNXxe4rGIVe8FoEKAuQhymlFQ12JDphJbi6GnTn8/hECA
 4plisz1cMR5hWzvm5YzQetRURxR/Uns=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX0qB1Z0Rh846j
 artomXYOwnXEuByhQfxe8ivQ7E7Eg/Y3n/2b27Xu7XAxrSL+ko6jLCkrMHlARSZufCKSMQtm6et
 nQdi6HSp1TSlRgulLbYCjtVM4bqdt531NUFxOdwdECIi9OqmPExegBLfEzQoXrWf0yNvIf0fIpF
 gRcAxbnii6PcW4lOjsYbpHAI14XMhT6CO6Sc0XO11dItZwwBZBPu+pMLXoj8pH/3R7G3U+ibZgO
 6hFbWJ3iCrL9ogZBHFfXsq+VdaK5SxC3+n+wUW6VY2Mlt/XWt3DY3J+GGBMqcJ44ray+FFigc82
 Ix2Hxj/Fcrh3VQPjEf7bjLm06LQTPkylncMl9CuUjiH4CwcUck2rz34ki/rz0/2H+CxGIyQtdvx
 P6EA1Js7GYO2yqEbDT1mIgZhTwNV1Uulpir2vlsH7RqiAJ0KB4TJvrcfJe2d3ufI3mXhz4NpREj
 hF6grMGTFdOsBKkR9yQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210022
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 21/12/26 1:44 PM, Gautam Menghani wrote:
> On Mon, Dec 21, 2026 at 10:24:22AM +0530, Narayana Murty N wrote:
>> The XIVE TIMA is banked per CPU thread. Its MMIO read and write
>> handlers use current_cpu to obtain the corresponding thread context.
>>
>> When accessed outside a vCPU context, such as through qtest,
>> current_cpu is NULL, causing a NULL pointer dereference in
>> spapr_cpu_state() and crashing QEMU.
>>
>> Add a MemoryRegionOps.valid.accepts callback to reject accesses
>> without a vCPU before reaching the TIMA handlers, while leaving
>> normal vCPU accesses unchanged.
> Small correction: In case of PowerNV linux, we do not have any vCPUs, so
> we end up using the HW page of TIMA (see XIVE_TM_HW_PAGE) which is a
> physical connection to the CPU, i.e, XIVE works with CPUs also, not just
> vCPUs.
> 
>> Verified with a UBSan-enabled build using a qtest TIMA read:
>>
>>    Before: NULL pointer dereference in spapr_cpu_state(), abort (134).
>>    After:  Read completes without UBSan errors; QEMU remains running
>>            until terminated by timeout (124).
>>
>> Resolves:https://gitlab.com/qemu-project/qemu/-/work_items/5021
>> Signed-off-by: Narayana Murty N<nnmlinux@linux.ibm.com>
>> ---
>>   hw/intc/spapr_xive.c | 8 ++++++++
>>   1 file changed, 8 insertions(+)
>>
>> diff --git a/hw/intc/spapr_xive.c b/hw/intc/spapr_xive.c
>> index c30dace4e2..ccfe06617a 100644
>> --- a/hw/intc/spapr_xive.c
>> +++ b/hw/intc/spapr_xive.c
>> @@ -227,6 +227,13 @@ static uint64_t spapr_xive_tm_read(void *opaque, hwaddr offset, unsigned size)
>>       return xive_tctx_tm_read(XIVE_PRESENTER(opaque), tctx, offset, size);
>>   }
>>   
>> +static bool spapr_xive_tm_accepts(void *opaque, hwaddr addr, unsigned size,
>> +                                  bool is_write, MemTxAttrs attrs)
>> +{
>> +    /* The TIMA is banked per thread: it requires a vCPU */
>> +    return current_cpu != NULL;
>> +}
> Same as above, the comment should say CPU instead of vCPU.
> 
> With above small changes,
> 
Good catch, Gautam. Thanks for the clarification.

I'll update the commit message and code comment to use "CPU" instead of 
"vCPU" in v2.

Thanks for the review!

Regards,
Narayana Murty.
> Reviewed-by: Gautam Menghani<gautam@linux.ibm.com>
> 
>> +
>>   const MemoryRegionOps spapr_xive_tm_ops = {
>>       .read = spapr_xive_tm_read,
>>       .write = spapr_xive_tm_write,
>> @@ -234,6 +241,7 @@ const MemoryRegionOps spapr_xive_tm_ops = {
>>       .valid = {
>>           .min_access_size = 1,
>>           .max_access_size = 8,
>> +        .accepts = spapr_xive_tm_accepts,
>>       },
>>       .impl = {
>>           .min_access_size = 1,
>> -- 
>> 2.54.0


