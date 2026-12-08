Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B12606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WQK24KnU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hz5VxTtC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawkd-0000iF-BE; Tue, 08 Dec 2026 10:05:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xawkR-0000fx-Jn
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:04:55 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xawkO-0007t3-NM
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:04:54 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ek40K1006043
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 15:04:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MJ/E5WCCIYlsdXnRz99IsPOdStkxStkMr2Q+U+N36Dc=; b=WQK24KnU3GpAb2cl
 r/ubqXCW9ys+su+p/RjYzwWceWNNKwzAihYc4+EAF1BxbjNZT3baypLw4sq79K51
 fCEzSF7uHLL1gzcm0PwROQOKXMicuFtA01BFuNsraIAa6N6P1Eoy1Ilsv5hmoJO3
 Yec6LZhvj+O1WhD+dDb7jUiAX5zncKlcGhuReA/tK0OWVAs9CyEZZi9LhGBAGZdY
 9RXDSUmdk6dJEAMlre8Qtfza2jroRwVjBFMW/hfz/YR7ArIsVd/0zWP52RLbqdM0
 5RtaeIL1YrGsjPgyekGeqTkdofLqrPIBpQVQAjynNT1wfuPzesv0SMXYD/53Lsw3
 2woByw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee891dj0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 15:04:50 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7d2ec691518so757528137.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 07:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796742289; x=1797347089; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MJ/E5WCCIYlsdXnRz99IsPOdStkxStkMr2Q+U+N36Dc=;
 b=Hz5VxTtC3KLgN+7mecxDyr0WUmsRypS9zPr5kyd4LvliyyTgf10EXoriZpEcMiGD/r
 JI+AIpyN3gAGK6o7Y+jCriWYWs81A3nSSvhp/4ujNlxtme8vp1Lf8JgqOgbZWb88R3vd
 Aeji29Df5nJRt1OpIFApXE9TAQXALh7iNKFgVpdYxNkDldHP216x/5M8tfHh2EzSwGDc
 0bGtS0EhzUQG1AYoacFa+0E2F0sqCf7w2lMVnzbxcEUWdZ0RJeNN7g+iYcbOpOh669Tc
 QKrlCrFarDT10cEg9SM/LYJMiCHbXPMzRs/HkOwiXsFqHyrG/rHlzNx4i0TZTlL0jxUr
 5YQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796742289; x=1797347089;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MJ/E5WCCIYlsdXnRz99IsPOdStkxStkMr2Q+U+N36Dc=;
 b=UXFZYXOgVOBZtiFktozFqToWJdCjZSKuvyQMestWqzCEGr81mM9kghs1TuZyxzW145
 X6C/cxm2aze6R+ieO3+qdjO8txEnTqyqeR4wTmPAcLqhI7LHoDsElTMBw8LzyNJ9/Ny1
 /fyGeeZCoBQsrJ8nMYIx8dC3KTi6T7ftUwyj21FZGqkxwi7anqyi33QuT5rEYRezrC9f
 quMc3dvpXcvAoij2sc39Kd4YhQ2ctdY67lqBqwtcXJGIrSJTxjzQS/jBBYPYqiWaBe1l
 U4wWbPqBiqtK7pmYRNgSgpwXHLe1mNDgBqC1lMNV++WXbWu9aanM3cLXiKYN5V/pFmGb
 hS/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHQnjuypg3AKFGL2LmL2lEsNmcUMgW99Dv2t/5lWwCKJK8sNtXzh/JTFJekaIC0ev3n5HVpIaZMEMhX@nongnu.org
X-Gm-Message-State: AB4q+uHsBKE/KW2Mn09mLS9XtmQXhPQZAIs+sqaEVCU+7jTUZUh9bNPj
 NRKqQJyO3OntNJ6lrgoxiEZnqj8eR9m6zDRAGdXc5u4MmHO9F62yciwy/dl+svquAvrG0S2CKQ5
 CeIDQIPNVREjwA6MYJhmik1GEN33VeOPoKW6OQThLKsTM0kmG13pdPYShHw==
X-Gm-Gg: AZFdTZfnP/HbA01v708WjMjoED8H0DtDapOvqflDa1BlUqX9y45toAlAzGG3YMLCjJh
 uAY6QeetFM4hlDSJC4k6akqCPXecOjLfebqZlZ/9zu1NnULA8Sq8iHJxtzZS5i4PA/lKgWM+GjN
 JOrKYZ/FOiMYR0xNDT1/j52UinxQWC1rv6Lq7z5p+qjadsMeHDk46hf+W38BMac45JwJH5fgUnS
 IYZzPz8P4lKgjrqkYKvVxgen0KdKNlFfDx+G4S/rom0CQevSl65mB4Oo/tE4zX2o4MvvWbMAFkX
 2X4+xuNiar2vI3BQKp8Nm6uO/8wGgHArir1yFjyfSK5+mY+03JK6c6ZSIBmNqCaufawaj3U6R8p
 wZTW/hZoRq+OKhoqe6qBo6gcJnDb/ABkPRtOKy/9FCR8z0pVhEbkQPF85opFA7bn+9XUXYOR90e
 Q5H6Vxlg==
X-Received: by 2002:a67:fa08:0:b0:7db:1f26:e4ff with SMTP id
 ada2fe7eead31-7db3175e06emr1312115137.14.1796742289408; 
 Tue, 08 Dec 2026 07:04:49 -0800 (PST)
X-Received: by 2002:a67:fa08:0:b0:7db:1f26:e4ff with SMTP id
 ada2fe7eead31-7db3175e06emr1312094137.14.1796742288812; 
 Tue, 08 Dec 2026 07:04:48 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dce37dc3aesm8666630f8f.42.2026.12.08.07.04.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 07:04:47 -0800 (PST)
Message-ID: <ef766f06-5efc-4c70-bf98-bda4353e8c92@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 16:04:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 1/1] hw/scsi: send error response when descriptor
 validation fails
Content-Language: en-US
To: Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-devel@nongnu.org
Cc: Chinmay Rath <rathc@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>
References: <20261208102423.35153-3-harshpb@linux.ibm.com>
 <20261208102423.35153-4-harshpb@linux.ibm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261208102423.35153-4-harshpb@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: eMwPtVJfqfHt7NQnReMprh5ax52wlghf
X-Proofpoint-ORIG-GUID: eMwPtVJfqfHt7NQnReMprh5ax52wlghf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX11uIu0ayvJCA
 1wx+AO7OG33GlFDbxczDyNcqzBZ7SwhL2Z8ScO7+NvfM4KPPlVzhNmUo+FMkY+uedfKqFq063CG
 t7+ulwAbPNMezzMRHkZkJ/bBtd/3vA2YiHoWtrV8blGlbYNp/KG5YMQkoN5x8xs+KfoWMgzzIbo
 4/ntfPXI9sHAQGdAWS274fQJHKt1Jj40YLgAHx/01gh6o7nvlyOalfLNQdYLW+GoilG/r9ytXa0
 HQ/6QjsWIWY2ExScHiZnpmTA6OegQj6FP2qgoo6RlBwherwxzR0+J7coedT/XJ0q4NeVw2/bFZb
 8B1AZUUipHJ8TN3JNbDnn0t/11R5F7q9ykEU7LmWrVh5caLBCT+mCSejMYyjuHIjruLMIeV9Z4J
 lif90lpMByNCbAL26XWQ1YSZ8YQjBW6x6qI9XKtsNNLS8JC/8k3vI542ryo8vSH+1FkcU4O4YmB
 fEWyK3GN7w6Zr1nTCUw==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b181c92 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VnNF1IyMAAAA:8 a=EUspDBNiAAAA:8 a=6s8rBv8_EZ2_GMbT4C0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfXxGBkCSFeDSO8
 wVQY95gDA8ozNnEnLyVfJ4KEAkpuw73jvKiiMlECViyucrg1NgAsMKe8WLJ8zxvXG6oSyO4Szj3
 SgRRrKdTYrDmTRvp8a3dF6uJVgeX4vw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080052
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

On 8/12/26 11:24, Harsh Prateek Bora wrote:
> From: Chinmay Rath <rathc@linux.ibm.com>
> 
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

This suggestion was 2 weeks ago.

Does this really justify delaying the release by 1 extra week?

> Signed-off-by: Chinmay Rath <rathc@linux.ibm.com>
> Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>
> Message-ID: <20261126075213.364201-1-rathc@linux.ibm.com>
> Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
> ---
>   hw/scsi/spapr_vscsi.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/hw/scsi/spapr_vscsi.c b/hw/scsi/spapr_vscsi.c
> index 1283590844..466f6d99e6 100644
> --- a/hw/scsi/spapr_vscsi.c
> +++ b/hw/scsi/spapr_vscsi.c
> @@ -854,6 +854,7 @@ static int vscsi_queue_cmd(VSCSIState *s, vscsi_req *req)
>   
>           /* Preprocess RDMA descriptors */
>           if (vscsi_preprocess_desc(req) < 0) {
> +            req->dma_error = true;
>               scsi_req_cancel(req->sreq);
>               return 1;
>           }


