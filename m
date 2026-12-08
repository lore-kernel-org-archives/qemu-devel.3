Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86EF606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=diH8rF9n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gNM4j3t1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawsD-0003I9-Kh; Tue, 08 Dec 2026 10:12:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xawrw-000382-3N
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:12:43 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xawrp-0005P9-Sv
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:12:36 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjwMi2426884
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 15:12:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 iotu2iubNI+7/jn/00qMK54Z1+fOOAXy9HR2brkKGNY=; b=diH8rF9nkSh9uwHY
 MmNf7Ph8VC4wBz9jh3sK9HdGn7/rYmuscxjWRZtIFEYoDKWlf7O3iwKWvzhJrojM
 iYtGT4AbapFXJPDsyyOWuS89/Vg4V/SQqnz+ppLO2A0UV30gGELVXX5RfTWlenaF
 iWfE2VTinS8YWVPvYNnRiVkIQa+9HX1RuX0ce1S2h2RIo7B3ATDYV9vEK0YeozPz
 M5d84RYjDIXjIZlc11z8siEPIB0BGPvBHv9uXqLqOINihKSq4NiwtvREi6pGYqTh
 ZfEzswaJsM0SWVgF6UhhfPNw5/C47R6w8mh7bAY2DFkhy/i0qv7Y25osTjbcTALw
 yHcuug==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp9m7m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 15:12:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-949b0d322fbso7292285a.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 07:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796742750; x=1797347550; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iotu2iubNI+7/jn/00qMK54Z1+fOOAXy9HR2brkKGNY=;
 b=gNM4j3t1aGrXoKZzdtTV19yx/sPjjipAMiv0JkNwj18QmMfla6Ok8qrSjKU9tiGigf
 3JrL0+yBXel8V2kz4jMNAaf8PSzHGr06Q2tJqkXGW/H2wlR0OqwGYXSYOWfjVOU4LqnO
 pNF/m2JZzOEA4vx7qigFn0qSbXHBsZtn19mtB5zZDQmbvvYRgSj3G0HKuYiHG8gRQzNW
 5+7Abk9bRV6Ch3ZbwYCHBD8JXPahOf+kmHQm5mdCkWpinl773r+/ySX/xeDikev0q6zc
 ZT7q8JU+9O7tzMURhrX9IOYreW8/3kDkNItR/qog9zvnTIcudTpbUd0Cg6H2cIa1JWHQ
 NC8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796742750; x=1797347550;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iotu2iubNI+7/jn/00qMK54Z1+fOOAXy9HR2brkKGNY=;
 b=Dn8T4fR/EcVeClIlT+vogw2j2SaZqG/rlMJlTWaOtrlOcohfVcCV0yFMVNoxijjHhM
 C0mhzVhWGxfTCwRvO385NqRdofBbP4xoGBwOaxZikQIrV7B/BNUfaL2Uf3P0DcDdnZ7T
 g/zB93vrVVvBrCdRFKalYqTaPM+/64CnXYyKH3oPnMYTP81Zwk3FD9kJPSt2CA5zEeMr
 Y3Dwxk5E9JAhmKbIx88iESKb6dJDrDt70f4o9GgCQcpFangyyAlZtHjQCSNf0UL7OYZ0
 A9nftvehTgkktRwpwjFAT+t9dkC/ZDGwEs2EHrkcZ3i3GeLZvLlRWw81T/nkHRtQHZ58
 yceg==
X-Forwarded-Encrypted: i=1;
 AL+hErGYx/J81MmkQ3zzImsxOdmKPxBR8n08E8StW+j+Nn3QKbh0esTN3Z4rm/VLT9kcu2kJY7GT7XOvWyit@nongnu.org
X-Gm-Message-State: APuU4Z9crdodqVVFRJh77ZxCFC3Ywqg3o3vJI2NsNsjiXeyIogbNLetO
 xCDASYrUkJJgWltOZLDTnExmmUFPUTe79xLGVXYRtT2fT+Ygp0nL28v3KyPhaMQ43vRjPpXzwHP
 QB1ZVTlHuRdzA92RhwwPxerbuoFg4IYvYSGO3D2qkUS0dvtBJDSEYa4KajQ==
X-Gm-Gg: AZFdTZeSNt8E09dZZISNT4BQmtlZCi+O7Yr7bqT1cC+Z6JXX96E5pkXLqmj3P0+A02j
 atx31/jwrxhDXZYaDlp5yxkS6+/kDGw2R5dyWh0ffDTegLjy8TUBc5nhGrEjPpyHSa59s0ZXkPC
 KaMNaQuNarEwN3cOqG/lPpI2sk/g88yktAcFmw5yKp8rPu0G2HBOXOU/TLs1L+ujV2UU15yNi6N
 u93KEV8CSFaiZEvB3bXo/xiD2sizngLcWr30eRdiz2GSam1qHveBTnqpr7E6jn4rftOrrZiTrY4
 jdc0dIEjAbC2KKMbIHxR4dlIF8b/esr0DG+YXGoLg9OeiUaKUX9+f8cc9wSAm5tvfqYw/kFPzpb
 /anqe1w2XvL5MqlnmL1Lar16N6PVCNyvZmY/RV1EE75ho2pHv23OexO9Eug0lMVvAA++mgfOzIY
 zFWYyCYA==
X-Received: by 2002:a05:620a:4495:b0:93f:2aa8:c550 with SMTP id
 af79cd13be357-94a827e1f0cmr2170496785a.26.1796742749632; 
 Tue, 08 Dec 2026 07:12:29 -0800 (PST)
X-Received: by 2002:a05:620a:4495:b0:93f:2aa8:c550 with SMTP id
 af79cd13be357-94a827e1f0cmr2170487785a.26.1796742749033; 
 Tue, 08 Dec 2026 07:12:29 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bae488sm93719065e9.4.2026.12.08.07.12.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 07:12:28 -0800 (PST)
Message-ID: <a22508d2-8621-42ee-8cfb-84211b101632@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 16:12:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 1/1] hw/scsi: send error response when descriptor
 validation fails
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-devel@nongnu.org
Cc: Chinmay Rath <rathc@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>
References: <20261208102423.35153-3-harshpb@linux.ibm.com>
 <20261208102423.35153-4-harshpb@linux.ibm.com>
 <ef766f06-5efc-4c70-bf98-bda4353e8c92@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <ef766f06-5efc-4c70-bf98-bda4353e8c92@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MyBTYWx0ZWRfX7bsNXLmyfnKX
 zOogHF49tuLduENEjyMMDtTx3wU2PTZWSgoE/0tZbc8FrwGJ2uaEi5SOgDmWbrgXejsgbIWnPcl
 r/79azjvdMPXGwTNMqQko4N1xFOzfZ8=
X-Proofpoint-GUID: bUFE5odcdrPKPA390VjoEtpHA7kKegaC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MyBTYWx0ZWRfX+3qR7iB3ZyAf
 yLH5aYmwmEK6GPKqNCIFy+fZZIbA/S7oEZMBCgHEGbC8x/Tao5+HJvPLiVqq358wN0CPsFQn1t1
 Ka4UieBbF7e+9zGNz+w0Ek7n6tONs/997cXdfmIvFmIQpRyqPB00917mLlfNjY+kup6Zq4cGLXu
 jXSNgwFHNLWsE9mQymQSLHPeArbB5rIsZLzwiNNR3NqjKpFYq9F0Iz5ZvWy4P7CF4dxCcqlgGGp
 hbqavc7rw/lBt7/newD0QifhGAP+Y8oozt3Z4YeSxgzBpJchOwbWbHwdb5beMrL45v9dd6Ausqp
 OSNB9RtsOo2+CyfUqrn2fAnVR0pxl39C9edyJMcZcUqAS0csuZ4oq/bS2If3iMkS9HYpKU4o4nu
 oz7gBfuqTIYWPMFpSRzJiC0oUvnA/UgJgE46g9soDiAGOnqf/HIZGebkrcI1VtczMLsfu5xfCIu
 85tiNv/gTr2bB68Bi7A==
X-Proofpoint-ORIG-GUID: bUFE5odcdrPKPA390VjoEtpHA7kKegaC
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b181e5e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VnNF1IyMAAAA:8 a=EUspDBNiAAAA:8 a=bXW32qGd7q6PGAYhEVUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080053
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/12/26 16:04, Philippe Mathieu-DaudÃ© wrote:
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

Bah apparently this is what is happening, so no need to reply.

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
> 


