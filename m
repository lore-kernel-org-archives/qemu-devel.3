Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D777606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XQcZYsft
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawq4-0002Q3-Cb; Tue, 08 Dec 2026 10:10:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xawq1-0002Pn-VI
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:10:42 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xawq0-0007bw-C6
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:10:41 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8F0G5m4066458; Tue, 8 Dec 2026 15:10:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=fVT/vx
 t5KBZ3qmj2UMZc8paH1c89FgDlgSZwjFhA8nM=; b=XQcZYsftRI/UjKs5oKgJdr
 LQVSfhWmD4KR+tLYmUOP7E71REomHkUGoBKgHG08mHeW9EysEN8AVkfDueXq4XRo
 lKUOMfq9zBS1ysWAcpXEh1HdQYOwCbDrneXP1YvT5O/Wp2m0438ZFnUe62k/h4OH
 McHTyFGUTli2LG8ehRDDOwzL2DCIwISU4+zU6NThdp+PQ0ZydsvZvpkUnrK4Wb4o
 lcpgcIb3uf+yH1AX02YstIV8FTnPH8hEOnf0kARnuzRRn1fRlhvshWzKoUu55GlT
 8TLMORIvre8ibxLPjC2UsatKsF5h/AKMI8RAGbhCgsXslpoiXLgMWGWwI/y2ucYw
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7ksb3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 15:10:38 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EnSrt113469; Tue, 8 Dec 2026 15:10:37 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6gssv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 15:10:37 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B8F9h4o18416348
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 8 Dec 2026 15:09:43 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1FCE35806A;
 Tue,  8 Dec 2026 15:10:36 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7116E58056;
 Tue,  8 Dec 2026 15:10:34 +0000 (GMT)
Received: from [9.43.81.11] (unknown [9.43.81.11])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  8 Dec 2026 15:10:34 +0000 (GMT)
Message-ID: <a110a178-80dc-4a2c-8bab-0f1315513fe5@linux.ibm.com>
Date: Tue, 8 Dec 2026 20:40:32 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 1/1] hw/scsi: send error response when descriptor
 validation fails
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Chinmay Rath <rathc@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>
References: <20261208102423.35153-3-harshpb@linux.ibm.com>
 <20261208102423.35153-4-harshpb@linux.ibm.com>
 <ef766f06-5efc-4c70-bf98-bda4353e8c92@oss.qualcomm.com>
Content-Language: en-GB
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
In-Reply-To: <ef766f06-5efc-4c70-bf98-bda4353e8c92@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX8eOkrypi9EfW
 oSWSoqqqRpMoEpDzPc0iA1hBE1Rjm3p5u0cf6fmc8rvUjSdLf7NgLC4OEQK0BP91QL+Po7E85SW
 nYfg/H5JbFYmw8zd5rTjfhCwF/IX9/3Vqucz2yLE6sqQCY5Gb7XRaWSqqI8DEP+S2maJpDRNITY
 Lkocnmqa/J28YdUxVoQzXakiMaEFZrjFZ3jNdZjwmVPoiTMZzAjGJWRz+BQtlB2CNFURCpy77XH
 lZH7ZY5RP3fgxkQX5YwxlnRTZvuC5HfKFMGccLh/iAk+iw/m6//QeB85dsf2Rogh2CcH4rsBPO2
 hgJo0Xf388l8iBaaD5M/Z0MO1oFmVsS0kWadUF6pd0Ihm01fIwZCFzNgMF7qhOpEd+uogcFk+Ks
 DFBmREt9JgrBFiQ+oXs5EdnunI++8NO6f1Pidr1dfPNkroSSknOFiTBjikJCUYKWtnINgOPwhUl
 EwOLvIndRoLY2d61WZw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX1RVfRmHymIhM
 4u3lzMe10QrFKjDRZYDGWExZjfl/CdIzUzrkgkHr4i+YzL8X+A0IYwqC9xNskL6YEK1OFUCcKJp
 Jt3Gjw+T7nN8EV+TrZ5ldDQYnFQIGmE=
X-Proofpoint-GUID: ODu6l7hBREBaj_X2aoQexE3W2874zVKq
X-Proofpoint-ORIG-GUID: ODu6l7hBREBaj_X2aoQexE3W2874zVKq
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b181dee cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=f7IdgyKtn90A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=VnNF1IyMAAAA:8 a=EUspDBNiAAAA:8 a=bXW32qGd7q6PGAYhEVUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080052
Received-SPF: pass client-ip=148.163.158.5; envelope-from=harshpb@linux.ibm.com;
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 08/12/26 8:34 pm, Philippe Mathieu-Daudé wrote:
> On 8/12/26 11:24, Harsh Prateek Bora wrote:
>> From: Chinmay Rath <rathc@linux.ibm.com>
>>
>> Commit 8a91c8327c (hw/scsi: validate IU buffer bounds in 
>> vscsi_preprocess_desc())
>> made vscsi_queue_cmd() cancel the request when vscsi_preprocess_desc()
>> fails. However, scsi_req_cancel() does not send an SRP response by
>> itself. That is to be sent from vscsi_request_cancelled(), only when
>> req->dma_error is set, which was missed in the above mentioned commit.
>>
>> Fixing that in this commit, preventing the guest from hanging until
>> timeout.
>>
>> Fixes: 8a91c8327cc8 ("hw/scsi: validate IU buffer bounds in 
>> vscsi_preprocess_desc()")
>> Suggested-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> 
> This suggestion was 2 weeks ago.
> 
> Does this really justify delaying the release by 1 extra week?

Not necessarily, it can be included in the final release if there's no -rc4.

> 
>> Signed-off-by: Chinmay Rath <rathc@linux.ibm.com>
>> Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>
>> Message-ID: <20261126075213.364201-1-rathc@linux.ibm.com>
>> Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
>> ---
>>   hw/scsi/spapr_vscsi.c | 1 +
>>   1 file changed, 1 insertion(+)
>>
>> diff --git a/hw/scsi/spapr_vscsi.c b/hw/scsi/spapr_vscsi.c
>> index 1283590844..466f6d99e6 100644
>> --- a/hw/scsi/spapr_vscsi.c
>> +++ b/hw/scsi/spapr_vscsi.c
>> @@ -854,6 +854,7 @@ static int vscsi_queue_cmd(VSCSIState *s, 
>> vscsi_req *req)
>>           /* Preprocess RDMA descriptors */
>>           if (vscsi_preprocess_desc(req) < 0) {
>> +            req->dma_error = true;
>>               scsi_req_cancel(req->sreq);
>>               return 1;
>>           }
> 


