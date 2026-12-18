Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C769606A688
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOIrDhSk;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hOaNmZ0H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeSxp-0003MB-1H; Fri, 18 Dec 2026 03:05:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeSxl-0003JB-Hx
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 03:05:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeSxi-0001Qf-CG
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 03:05:13 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7QBb31837295
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZFDL5cfb6n/9rABgLk0Q0TwmMmofpCvpRFKV8VP+idk=; b=MOIrDhSkftPmWUXk
 YaRXZmgclbXvL8b0Y3ErC06pOJG/DmaocCuospUrcPtidwzA3OnCI0d/khJNc5b/
 Q9Fo60kdKD8l5qX7ngx5ET6CaBqrAFlQSbokGKAveMGQki7wA1zQDhU0T6Q0qtcC
 DzFytDVpi6e6jU+qgnPH01lYEdfAupJ4A3BEPIS0ZBiZE2rbsFa+Xt3boAA18VPA
 YK/5njo0PNiNXUjUmDYjF984Wg1GjfHcstVxK9qSsdhEo2hN6hnkQSlQ0bD1ywoH
 3DrXUfH1OM3cTkng0TnZKLxfStd+pddsqNkrTArz3/u7xnmMf1osfbb1bKi9FN46
 ZvcHuA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1j9c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:05:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94e09c4d687so302604385a.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 00:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797581107; x=1798185907; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZFDL5cfb6n/9rABgLk0Q0TwmMmofpCvpRFKV8VP+idk=;
 b=hOaNmZ0HI6808pHuw96SqEcwItI9+gdC1d+jaYKUt2syZZWSmwGCdV0mTASxuYzH5R
 URZgHVYVtu3WGN4qXkt1xy0Mk8jB2Lj4twnV6ctNp/VZV4JnoNCnasDE5pXwW4hxUwgl
 fDTE3Yzz4QJmlRGs4/0afTlbge5xwMtpxa1qPI8az8+HiWV1W3wjkS3fEOSG3g24TtCt
 VQMxOjHUmZ/P4A8cs5TXLLA/om5lGoWImP2NSKCupcxPtoK5ndbMQgj5erUZEHB39hp9
 uCO7sMnCaFiipZWpQ/nMRNfdM2V9sLpybvdPL3rfRDc/sf+4cIGXafQom9T+mi/fv5lm
 +iQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797581107; x=1798185907;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZFDL5cfb6n/9rABgLk0Q0TwmMmofpCvpRFKV8VP+idk=;
 b=1jaf6kvdU28W+h56MuT+szMIiYTzyBunmmmzo3NQlN3wFHNt87Jnn4oOL1jhaUbl3M
 cM98hx22xqOaBGwnhCj7+MLQV6X+Uqt2I0/ZMivyFkzC8NHslGBwTKucRItOSMz3hIEw
 sTVztlVN5gyKAZtNxMfg0Pwk3b07ZrMHpnNBmwOgnJFQtTK8Mry0ggVNexjZz016PD3U
 w0duih8yOqJwAHN5f/jcbvlOGTH5NAZY02sLXca/PTTbOc/lCaA7fIeaVNe+2fQV78hY
 2JOwzrZbY+sFyWNE0GUJl4Sd2czZQci7ImpiaPYWyNqQt2imu9QJUIy4JH6P9E4XXa88
 wmXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFBeX9opoxVqD88zSQEqsBj066/GP5x36jHvkhH5gpcqeEmuj3O4GauGlQwoZdkEHsDvOUf9ThAYNuD@nongnu.org
X-Gm-Message-State: AB4q+uG0QhPWDTdFz3lqBQ19dfHnsrdaYAobxvkrgZOml3clIYgiI7vK
 83EOo/2k+k3UxT0ccJvVwHIU8l6MmFnn6KThvfyeEgyu/kbor3TdCr3L6ry24/6BJU0zoA8ttEH
 7lsfFXungmiM1tx235RKCnBCxkcs36fs68TsIoEQ4AoXlo2CwSN/h8qZdng==
X-Gm-Gg: AZFdTZdDVVTNlS3r7FIlLhJOPmeFa71CmFBSvHLpGNca1JoXUNwNwofQGayySDFoGw8
 V5i4/hETH40zjL7IXIo0qUDzdWfnyaREtMX/d7jbFq1JZ/R31+Cj3B7ZHaSFvExWBSas7xbRiS4
 YBjIUrx0CIMSepmaLISAZqO1NqHogMVUcrMN3t7ZeOXQC7hlkWn5G+umnAsagvWw34Bg6PUUgIp
 HVdO3SDxVKHQsyrG94u+1qPwT52zMXhKCKjUrpMCJmaIpVqpDrgqalm1kdqytXs+iPw/snO6cKM
 AUfWe0OMGNrGnLgVqtdoPbh2ztcUnrX0um+bc5FAsR2Ve2+Xi4Y3FKraoboImzuolQ5wduKrD8R
 FJPWaaERm7PAOAttPEPu6/X917vvYmAaYvPeNlXQ66a30oSgADbIqRzHvoeZGh3q0KGoGZtXB/t
 hFx2bwfCruRzhENQgV9A==
X-Received: by 2002:a05:620a:6687:b0:94e:c429:1f15 with SMTP id
 af79cd13be357-94f0ea77c04mr619417885a.2.1797581107245; 
 Fri, 18 Dec 2026 00:05:07 -0800 (PST)
X-Received: by 2002:a05:620a:6687:b0:94e:c429:1f15 with SMTP id
 af79cd13be357-94f0ea77c04mr619413785a.2.1797581106805; 
 Fri, 18 Dec 2026 00:05:06 -0800 (PST)
Received: from [192.168.69.209] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b5d08sm269286385e9.14.2026.12.18.00.05.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 00:05:06 -0800 (PST)
Message-ID: <ee2c3f08-585b-4787-8279-6916d0a74d18@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:05:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] docs/about/emulation: pin the Lorelei release used by
 the dlcall example
Content-Language: en-US
To: Ziyang Zhang <functioner@sjtu.edu.cn>, qemu-devel@nongnu.org
Cc: pierrick.bouvier@oss.qualcomm.com, alex.bennee@linaro.org,
 erdnaxe@crans.org, ma.mandourr@gmail.com, riku.voipio@iki.fi,
 laurent@vivier.eu, richard.henderson@linaro.org,
 florian.hofhammer@epfl.ch, qemu-stable@nongnu.org, qizhwei@sjtu.edu.cn,
 yunwang94@sjtu.edu.cn, xiamy@ultrarisc.com, xukl2019@sjtu.edu.cn
References: <20261218073640.487649-1-functioner@sjtu.edu.cn>
 <20261218073640.487649-2-functioner@sjtu.edu.cn>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261218073640.487649-2-functioner@sjtu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24e934 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=P6Zwdmi9biTyku8SRrMA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMSBTYWx0ZWRfX/WnkusE8BTmQ
 lFd4X9/w5m66gSqdX4v14qaqJ7nbuumqR1VHPbKploy1BnV15EURcDbfXOnT7KgksF1HKROHNRx
 jQHWT4rnl2aqZzNny6M9rRbzME8Zj7GNNpag7QdiMpH1O65aJ+JGg1IcqoYcfqhJ1sUq2EOn/dS
 WkaPGxn4B0bXstwh/jW45hpu3GrKIY5RKZrVSQ8Zde3zmhAuw3wpAS+MICsneQWJKf1eD04Gxzy
 JM8QjBatVM8i6e1OZYJjzC8ddb/bqep29Rg4dHGNHAN2Lx+jgJcW7JqyQ1JL5o4QOhIwhcqp8mZ
 RUbDF/3vFkPo5qKlIZp/FDmAgbChaW+zLDXuU8wsl0pWbioG3bwQ64SmEVqU1pbOdCLlZSrz6GU
 XrcbRO45e7VUxjVfEej4646LOdxdJfU/kBJ1KGj/hR4QNuZItnvz5owClVBZXQWamoUDA3YK0Rw
 ZzowVKrNSFAU/eosgeA==
X-Proofpoint-ORIG-GUID: vqwTcAYb5UMdkCeRJSYXh5vuhkR7aqlN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMSBTYWx0ZWRfXymUVE5+7hanh
 Lo3iz9c8i+wnMVjdJL6Jxh88MQDE2q5CCCQ9WqEaleMHQx8AA4DaVGJ3IVhDZkZeKi9r51zp/G/
 QKR1mioDairZqR59bkWzSFyL3hHZbQ0=
X-Proofpoint-GUID: vqwTcAYb5UMdkCeRJSYXh5vuhkR7aqlN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180031
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On 18/12/26 08:36, Ziyang Zhang wrote:
> The dlcall example resolves the Lorelei devkit version through the
> releases/latest redirect when it is run. The commands in the documentation
> are fixed once a QEMU release ships, but the redirect follows whatever
> Lorelei publishes next, so a later Lorelei release that changes its tool
> interface or its archive layout would break the example in every QEMU
> release that already carries it.
> 
> Fetch release 1.0.8.0 by name instead, which is the release the example
> was written against. Newer Lorelei releases remain listed on the releases
> page that the example already points to.
> 
> Fixes: eee8e58eed45 ("docs/about/emulation: document the dlcall plugin")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Ziyang Zhang <functioner@sjtu.edu.cn>
> ---
>   docs/about/emulation.rst | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

