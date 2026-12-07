Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06A8606A31C
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VSQu9yHT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gy32jC1F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xafw9-0001du-01; Mon, 07 Dec 2026 16:07:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xafw5-0001dj-QU
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:07:49 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xafw1-0007Pv-Sv
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:07:47 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7L3RDY061419
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 21:07:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Awe6E7n/tDPZHbDH/82tpeTAMZrjsqLvqdEXsQAZgPw=; b=VSQu9yHT/OvuZTKl
 IuQX5Ny2+jr3OmkhI+3lnyR+pMwjjKjsBv536UoyRcXjqC/iw8Pm2Q1JPm+13iQJ
 Gez1fdqo/I+hxhfmCnGM51qIdVklBvHob+cOlhZTOyD35ctHvOizTX/bILA0kJg6
 Bo4ONW2pMW2OLTn98+fpIURQ1gJxE5H5tjDYVTSPH67eSoRnn5N2nb4Qzsa5u3ax
 XBkJvQgnW15DrHxpePVhMEuL2Wp+WAJCrMMaGmC876QnyxkMMGamxUWfyzs3qsbx
 L52iNJRHa46eBxT//ieg10Dl3IuwcNf8k9E3XUaS7FF8b8NKGZ+AAd0bg5pRnNP8
 16J0PA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf42k62-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 21:07:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9495dd0f07eso778957185a.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 13:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796677662; x=1797282462; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Awe6E7n/tDPZHbDH/82tpeTAMZrjsqLvqdEXsQAZgPw=;
 b=gy32jC1F0Iw5Ilt9JFBGkLFm9QESW/LSN76eYnhLpB3Gv3Rupbvs2yqZQvLnXc42r9
 Iy0jJN4M0ZPY2uaP9ba902+Cun4MUXx5hqBEAWFV5zMozJB2pAK2A0LUW7PlSLPNSlTA
 2fQh0x6JurxXMhnh0PFIViv6DDgIjMgxMAeRs0BJVn50w1hJgTsdEpPrswAdtxnorjAp
 NV5tD1PLT7uNC11WZYoUENYNe02kd0UF2+rQcPp40UQWZweICoaviUGtPsV5Xxsjesvk
 6g2VY9sC+t+XDWz9QDUQYgwwD3i7HN33PFK+8odSIzt8IhdR37nl4Yzo/xebtcnRJQD5
 1RLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796677662; x=1797282462;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Awe6E7n/tDPZHbDH/82tpeTAMZrjsqLvqdEXsQAZgPw=;
 b=LiJIGcrPmwwCqBYq0ZaThbH+aFEM5ePFOrOamokVsHiUdbFTv1Mhs7eQo0pWiGOmT8
 ukw7pIMHNiCVS6DjJOqwtZA2K8EJlRYBcnOoVtjCR7g3Th/mxCAXMXm0uSIjhyOHkxM3
 MPZEpxGGHMcWklKmR1/MKsGep7DZNFTU5bQOnJ+DCrV572KXgt03Qd4mzohV/eH9MwWQ
 vr45vWOpxEYZsPO/bvkn5xwrlsfoo7zg4N+ObwCQz73TVp4KeifEhpaYELCpG6Y2O8PM
 BIEnUm9x3O8C2G1dxCIl2FQth8Z8hUFMVjPVp6dkotd+k5bx2hiooICKI0nTZzngjLz9
 62aw==
X-Forwarded-Encrypted: i=1;
 AL+hErEd66ANnbbEBgyjkPUdqIrqRqAcXUvLNmlcI8S4h82luPAv0jmt6lTQO+U61wzfGPOQ0wgc/RM0oD/K@nongnu.org
X-Gm-Message-State: APuU4Z9qSsLgGPAzKOp3zuA8yNhtp4JQpfvEjZK/GP6hdznAptTAz2XV
 p8tYwiq0fYLQ3v7kw8fvimqeoSBadDWL4QTS/u0GShdsJYtJ9ayMXwqXgjbTjGIN4m+0a39K5s7
 sFljR1bvlWckBkJANR2pvrM7vfcI1ei++w2fbz908w6RmmcRYdz0Lnc/aWA==
X-Gm-Gg: AZFdTZf8nIzPc9uRooR3HBE/1U3Zgmmjta7NwmEkCpBFq4r9fwjGfvQ+z9Ziq8t5ARt
 IwhkZ/hNd+9lAxn3oEXqaIlqv4xhYMnqOPsqYhvaRpNnSUjPMDTNzC1rixEI7H7WY9ymPg3YJQO
 KvjlpA4P4Q1eLevKVJKOrffUoyGCAlh4tEZkT2qHjREYr1wL519faUyIjcuw7ouPBQkJtIsukRM
 0zYKFi/808jlToiOkd16oJeb3iF8aEwuklTXpR2IloAh/C5zaNs11P9V1eXVjrgVWhK2X+AxLOO
 CefmGxF29x3/AKIzEaDlH4VTCCHHlF+RaAQ0Tb2gvfeXQxPvok8M+X9krJTU5EVpKHfnQCEmUcd
 QmCtNc0elOUU7i38z7LJUV8yp8+PaoeuOhW3vx162NDrgFCCFKLIVqmqlnZ7d1gMoW+S5ACKS5O
 yUdTtDrQ==
X-Received: by 2002:a05:620a:444d:b0:93c:5bfb:9a80 with SMTP id
 af79cd13be357-94a826b6f3bmr1713087585a.3.1796677661861; 
 Mon, 07 Dec 2026 13:07:41 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:93c:5bfb:9a80 with SMTP id
 af79cd13be357-94a826b6f3bmr1713083085a.3.1796677661311; 
 Mon, 07 Dec 2026 13:07:41 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06baeb2fsm14793565e9.5.2026.12.07.13.07.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 13:07:40 -0800 (PST)
Message-ID: <88177cf4-c8b0-41b2-b9f3-59561cb873e9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 22:07:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 46/48] hw/pci: unconditionally expose the 'loadparm'
 property
Content-Language: en-US
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>, Yonggang Luo <luoyonggang@gmail.com>
References: <20261112133054.1977618-1-berrange@redhat.com>
 <20261112133054.1977618-47-berrange@redhat.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261112133054.1977618-47-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ib4yGRHVzmUaeXNSXFhzSva07WNhi3PD
X-Proofpoint-GUID: ib4yGRHVzmUaeXNSXFhzSva07WNhi3PD
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b17201f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=s1j1TPZuhq2zyIakFqQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3MyBTYWx0ZWRfXwwfMKxFRbZ2r
 e7N/QEOY4UuL18TK+I6ShK4JLNjHWPG/GQQQgejBSKCnZsmwH8dotnNslFgLheMtG4B6QAUAay/
 GSkDKI6OF19gVPqxNtDrMN344FhE6aM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3MyBTYWx0ZWRfXya/Q8TasmY8I
 IO59aY5nsv3nwaQyE36w9EFVBSh5LzS2YfGNyU6vX5Q5xFR5K0QZ81Bl4aQJ/xhb9drGa8R2jeL
 x+KAV0s/yGl9arF63AE99hyRXJm2Gki46dXRa5e1jl0VFcCemT0E76F5b/+xOPLS3yBd09Rqd2E
 D9FSrfxNJsR1V673x56a3M3X7HOtENYfV/RGOTLNeG40qJ9HkzTvqRLKPmadXUCbMQDHodW5m7f
 0WOx73i+hR+ywkaQUkdBG/jFXrhmZ9tbgWbWlmGy9Pa94l6pFle+RIxrgR9Wu7tLJXXG0yuk7PB
 +WAsmCpOxWfqrpJxuXpeUwKZs257JK0sWnG5/jfnyjj0zqvQC/Woh9DdjkjBD/QBvblkTsE5czD
 MKyc8z6IIGrtkfRn2xKRLcz9Mkf6HSrzXjNS4JmOn+R3z+vKh4bOrUn/PjswE7i0J5AO1pfWn+w
 V377MsDglDxFPihs3cQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070073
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

On 12/11/26 14:30, Daniel P. BerrangÃ© wrote:
> From: Yonggang Luo <luoyonggang@gmail.com>
> 
> With the multi-target work, the goal is to move to a single
> unified QOM tree that applies universally across all targets.
> This complements the migration away from instance level
> properties to class level properties, which again aims to
> ensure a statically defined stable QOM object model for each
> class.
> 
> This requires that properties are either unconditionally
> registered in the class, with invalid options rejected
> at runtime (for example, during realize()), or that distinct
> subclasses are used for specialized use cases that need a
> distinct impl for some targets.
> 
> It is harmless to have the 'loadparm' property registered
> unconditionally so take the simple option.
> 
> Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
> Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
> ---
>   hw/pci/pci.c | 18 ++++++++++--------
>   1 file changed, 10 insertions(+), 8 deletions(-)
> 
> diff --git a/hw/pci/pci.c b/hw/pci/pci.c
> index d8b117799f3..32049394691 100644
> --- a/hw/pci/pci.c
> +++ b/hw/pci/pci.c
> @@ -2889,6 +2889,11 @@ static void pci_qdev_property_set_loadparm(Object *obj, const char *value,
>   {
>       void *lp_str;
>   
> +    if (!target_s390x()) {

It happens s390-ccw-virtio is the only s390x machine, but what we
really want to check here is the machine being used (s390-ccw-virtio),
not the target (s390x).

Same comment for following patch (scsi).

> +        error_setg(errp, "'loadparm' is only supported on s390x");
> +        return;
> +    }
> +
>       if (object_property_get_int(obj, "bootindex", NULL) < 0) {
>           error_setg(errp, "'loadparm' is only valid for boot devices");
>           return;
> @@ -2906,14 +2911,11 @@ void pci_qdev_property_add_specifics(DeviceClass *dc)
>   {
>       ObjectClass *oc = OBJECT_CLASS(dc);
>   
> -    /* The loadparm property is only supported on s390x */
> -    if (target_s390x()) {
> -        object_class_property_add_str(oc, "loadparm",
> -                                      pci_qdev_property_get_loadparm,
> -                                      pci_qdev_property_set_loadparm);
> -        object_class_property_set_description(oc, "loadparm",
> -                                              "load parameter (s390x only)");
> -    }
> +    object_class_property_add_str(oc, "loadparm",
> +                                  pci_qdev_property_get_loadparm,
> +                                  pci_qdev_property_set_loadparm);
> +    object_class_property_set_description(oc, "loadparm",
> +                                          "load parameter (s390x only)");
>   }
>   
>   MemoryRegion *pci_address_space(PCIDevice *dev)


