Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA8B606A33D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EMWD+HWT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxUVFd5V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdvzk-0003wX-Eo; Wed, 16 Dec 2026 15:53:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdvzj-0003wP-AZ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 15:53:03 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdvzg-0002K4-Kw
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 15:53:02 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6jtr2540326
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 20:52:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eLJNvnY2VVhF7obDAn1ukTqJNH0haM63TpsQM49FrVY=; b=EMWD+HWTyERzMT8L
 2spmYWf7Q2uG4UxMXArUNetl/xNQNaHcUzrkM4k9Pwy3+TcF8QEaWnW3zfkRFOtd
 gUAxHEU0/uvK3iNw6aqBOzKNVtWgElm/VR0GmDYgw0Bx1D5iBjCsN/i0Jcm57Uno
 DGsH72KfJSNISoCBmGzEAH4QFVc83dAWUJo1g05Iyt/H63K57XEmIqkAO6L2C/6i
 UxE4dGuieE2aLbyhsI9+j4q73aVv/zUD4ztKKU8h9JuIotfiy/sEqaJUHNiDSrUV
 UzC3Z/QWYmBSeNjHb6MAjMS0AyyM2ZxZFIaSXg3fFa0aKU28lpp25moQ1NjMnlB6
 LVx6Sw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h1pgn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 20:52:57 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-921df40991cso30565766d6.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 12:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797454377; x=1798059177; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=eLJNvnY2VVhF7obDAn1ukTqJNH0haM63TpsQM49FrVY=;
 b=GxUVFd5VmYdp0EH+572x+vzzzy0gd9IxS8AwO0/iqo3rrYPrRbypig267oBtzA31Bn
 SMOCeHc69lZJZtexSi8TEaXCDN3Imr8LUrTtgadlC4NMIxWGdUSmC1/1PsIldaij73F8
 KGKkm4MA0X1OnpMVmidkSrnfVi2+yZmONSNtNhdTBKmL5WDkO+L7UiOty72WTe1WbDRO
 ykEGK97W+PkLC4/NhaM7WF0vRFC8qqAjGwwUQN0fj6kefkgtOtDjXchKJLkLDLNV6qK1
 tVAB7woT6bEtKa2ylorkWIT8/VaBOdZBqyFfKhK3vYThWt8DXqe3941F+UBOoOiIsqte
 HuQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797454377; x=1798059177;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eLJNvnY2VVhF7obDAn1ukTqJNH0haM63TpsQM49FrVY=;
 b=c0M0SM62ZJpIJpy0AG334AAu+xk8rKmN21wskizgf99ayIZjjgue43LjTcB0GbAR3o
 81BLeYC97fvzcwmEhbN6hJhFTjqzzA0/6MsIgolabbY6p0+9e3xWJW+kxxfiUFu2XR7D
 7GOsGWbK1jKK3OcYi+zOy5niZs3U3+93qPPq3f1x3aAe6nOmrQGk1ek5Z2QV/eIa9uuq
 eucLSPdkkTwWLhCxwRZ+rCW3h3P0Pr9JRG5moURX/8BsD56edKZJ88K4pG/r7QiUX9pT
 8lJ3uSpNS9aqya4i9u38C8zZbkxibXHlQIPRfkvOy+/j63447oK6dJ5v70RiUoH8lkLJ
 BqlA==
X-Forwarded-Encrypted: i=1;
 AL+hErFdY5DsEYt0Kf7cgjN/5WFDds2efl6twhZ0S6cU+XOlHknG8bGiLHxTvrgf4I5Mk/KCJiLUrH1UKFxU@nongnu.org
X-Gm-Message-State: AB4q+uGr0GtIedtB9U9Jl05dBLyzaE3J+Add8Mo9oorfVi4ilHdDr9+k
 NAcFe3UEVpNQpcdVMjoEbN3i/XU/2Qr0WNmPsqb4jJLMkR+L25MIa15HoQJveNSdz9ELrC151y+
 0TQXw7ANM/BAI2Mgtm3NmXgboDU5zDvnkO9S90mtdsqQG5UW5OITl56g7wQ==
X-Gm-Gg: AZFdTZcwRCU9lgxW4HYbOULgYBHYDBC80IDSZBjKnxAtZZpEuJw8YnFDqfSkC4aie49
 4vbPHwDSd2z+ov6V0du16Qb8+vHojYGHO97mNgF+r04g4YbIHsVdu5QzTayX80vlzsaRSfjbeiP
 OTCzvq8OpDca50OFwFstEpBt/IthEJNqeShNv1qE3YGNgfyrTU31TZTfn6/UdaCniVbAI+x7edP
 woIBi8ZNJe9Qszx0gQ38JzjIjRBKsdGiJIMOmuNsL9dAz6Dl1B9fy0ztHiWcHrag972fDt76Fbz
 snDOECKzKb/j2HzzBU6cXK8uWL/PjSIDzoODiY4ZwlLF04shetNcJ/sPtH94ifBLMVu1NAQ/mwC
 e4UN56dak7EGDYpmfWUA1kvwa8cTqHaAH3SJHVmYqnZlIZRcJkpLEE7z7PH8rD1Y6HE1EJ4Qufj
 DnOmwdKwgqfNMgoKrQrA==
X-Received: by 2002:a05:622a:4644:b0:55e:ad68:7a50 with SMTP id
 d75a77b69052e-5603fe1fd11mr41651891cf.18.1797454376623; 
 Wed, 16 Dec 2026 12:52:56 -0800 (PST)
X-Received: by 2002:a05:622a:4644:b0:55e:ad68:7a50 with SMTP id
 d75a77b69052e-5603fe1fd11mr41651411cf.18.1797454375936; 
 Wed, 16 Dec 2026 12:52:55 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcaf37sm157897025e9.11.2026.12.16.12.52.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 12:52:55 -0800 (PST)
Message-ID: <f1278455-f1ac-41d2-83c6-3a26b5514651@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:52:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/15] hw/dma/pl330: always create an AddressSpace for DMA
Content-Language: en-US
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-4-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261208225801.1458801-4-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX5lEvyfC01Kl4
 x3QW/MM4OgyJ607RT5OPa9a8yl3DziIT5HXtP9YX9ol7/vFMT8pFbuyiwB4eNjvhxj8mWqpLiTh
 oChBvOjqJB557+hKjieIsh1mq7ARLbb0laHF6F5R1ujYQHMtTm0Vwvq63G9q5aIXkvoTpyMIzz+
 a9rRFidYY8iEdQCcMiYUY6c2zPE5Qs3DDTa8+i4Hj5cUFIAvxGj+4wAazz5fIK9HCvGYSYGhBse
 Up1z/yhjxw9gXvFE9kqddpWCt4xtfRfZFzuRS1JG2g1svk9yj3q8yP/wWuETIkwwYfTcP2RAklg
 2EP63H2ENorODIUEfGRsbrM1Lqzk+yXScHjQdzE4jKkRirABDreXcrFodTNLAASCFFD6yNLrGgB
 HG5PKT7NqqE2DfA/UxSwT651dpLwF0dK/GOWcTN5k5OHuP5KAqksjH/DoCebfX3D+LKFb68ntxP
 0Dsb1oQUqYqEe/L9TPg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXwX/5/JKHwXVN
 OfBGrwuFwC0cRScjnLiUCtRmOCKgqQg4zXahF56jj4Af1Xq0NBfuX2yT7LkO7ILbNDXeqleLcez
 HKxPyBRt3nvbkG+yDRu5wBcHiBYKfBA=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22fa29 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: 9VD3WXPqXCdke_dbNvxmgP2apm_rNLlG
X-Proofpoint-GUID: 9VD3WXPqXCdke_dbNvxmgP2apm_rNLlG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083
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

On 8/12/26 23:57, Pierrick Bouvier wrote:
> Remove the existing optimization to reuse global address_space_memory,
> and always create a new address space from mem_mr.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/pl330.c | 26 ++++++++++++++------------
>   1 file changed, 14 insertions(+), 12 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

