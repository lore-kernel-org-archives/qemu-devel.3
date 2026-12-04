Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A55606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YqSosfIg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hGNBl8sT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZSHY-0001mi-QI; Fri, 04 Dec 2026 07:20:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZSHT-0001mB-ON
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:20:52 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZSHS-0007N0-2C
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 07:20:51 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIea32471583
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 12:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eT5tHEq1q8vPu3LrH26+VZ56amqzvFNreuh9b4IUGz8=; b=YqSosfIgW+vNcm8l
 9JKZzYUVzGSjHhYl1xC8mBl2szSL1ju51j9tjBQ2W9m8F715HOu8ogcgBeysuo3d
 xGt61Sbw/BY3WkGQxdHQWzq1MJZg8rsCc5vusg392NdG/jlGvBqohAvEzloCcI6O
 29AKgaEXiwJ6cbx35BOqkhyLRO3lDIG9BdP39Ex22qvVadNyFTbDKyLmngFQgSOG
 wrMYEFfbVeB4QUeuQCm5y16YYFjhvyxcHdjfxSsyduZPMHUhqbhqGigwqcrObe69
 aM5Emqv11KPPpbk2nkAR0jgGRevBYJYaZzEWWR63TdNcEzz2zt/iSkLYsdWG1oGK
 sPBe3A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs9hc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 12:20:47 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-948d83322f6so124391285a.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 04:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796386847; x=1796991647; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=eT5tHEq1q8vPu3LrH26+VZ56amqzvFNreuh9b4IUGz8=;
 b=hGNBl8sTj4OxsPjn56Mmwwh8km9r9q+fk0GIqtbi3WQzzIGV625ry3E8uggudZboi6
 Vbxnrar/iF71NCUVQZioZk9aJe/QI7eG+f1sH/zdfg846PD8jhwEcE2LJYPuuTvfP/wD
 2ZajPfbPK0+bx6DLwbAeT5aLDUIWs2GUCyGK+juc/bAFk5gWJN0AQqR+QdddtYpFX0Y3
 hC5KsSeSHG3L57EwdOxsOeZ8SSXc96YZbEG3B3VK7SzOpqNAad38utl7wd+/3aXQeQSB
 BHgdlrUyskeqU4wWGC3tM6ltaaJWikJ8Bq99fnco+P2T88PgUCGtHNSt9L+lAxwPhFL5
 6NLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796386847; x=1796991647;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eT5tHEq1q8vPu3LrH26+VZ56amqzvFNreuh9b4IUGz8=;
 b=jj+dIRN5DDy7rXRARJtY5NB0z1mF/AwpAZUgLbe83oXBuA0qqd1F8dWKDPF4sVIRqQ
 +/E+rWuLjS/itNULsn+HFuRBf6r3sZhYdnIXaXrrAHaYF5DiNhiViEEXOrJZ5xGZNHyH
 SXzDMFPNKhRDyf+SekA1E3iKX/GDwHXRfXjPnqxsDnEN87wYkXgJSh30gZpwmNsf2Ppp
 4JAXKPFHW1yZtN6yn6zdFmGwpdNqPTgceaiYFBfdzsOPMzyAzVd7HCVMVynEYIsjPwt+
 R49uoO1V2Vv0E+nj0M1t+XS7+aJ27SDO4wtXbRhKMbEt1YH12UbJaPNJYdYHhFNryons
 YBbw==
X-Forwarded-Encrypted: i=1;
 AL+hErGjtiVrB2Vi4a5aefrZgXCV3lCKKxPaoD177LXmAQqAvyWCbBEiKpEXMOR8mGifXIjcy2D2o/9vAL5Z@nongnu.org
X-Gm-Message-State: APuU4Z9VMXKbDedkEHapX84YdRfByNMbKPKANsRWhAfZoTQgFNYkyq+s
 8OeArvtd9TfVJEJL2QLd/qaDDm+gpX//sGDGeefDwx0BzQ0UOLzQoSZMZ7NcmcnRbzqsTkkUYRc
 uytM0rj61d3wiBv/SFG7kwu8vYGx4F6ZkPORuKDTBtBw298GY3hJqXlI4lw==
X-Gm-Gg: AZFdTZeQ4/DhPmH1On75e2myZDpN7Y9h0VqNVv9Lf7OU+b8O0fuALxSNoFZhU2Mae+N
 nCZkt5X85ffOqnYkE6zTWUAqJKCX2En43yviZw93GlJs6qBajaBvmQi8G2YXMD+8mQbVcAINiVE
 +41e+CXsZS3X0BtiiuqC8WVdvdPjJ2+Ro45HNQIs9vADzEloRqNwknIOhPfGKPVMbaSEKmgh3vU
 zIR9O+xNdr3UIU/5P7am5Ipq7ew+oRgd5UKmiAhiua7GLzqiylBU+st3qLM+m96gU5Lhl2OIKWO
 QSq5kVq9eG30wy6kz1tTZDTmxoYcM8Zq3NRWMMNDuOEeccrpQLIihFZjJFsQP3yfOsZS5dX6e9o
 gkQkO6yj0HFpxP4JeGSqnoG5iQOQpsqmRgFIFN8zdJHET7Lk9LzOZ7zAIYvLtvCTZnjrYUKcwjv
 xngWq0MzdXsKfylzRGCw==
X-Received: by 2002:a05:620a:410b:b0:949:7dcb:c7af with SMTP id
 af79cd13be357-94a82f36467mr268455785a.64.1796386847266; 
 Fri, 04 Dec 2026 04:20:47 -0800 (PST)
X-Received: by 2002:a05:620a:410b:b0:949:7dcb:c7af with SMTP id
 af79cd13be357-94a82f36467mr268450585a.64.1796386846728; 
 Fri, 04 Dec 2026 04:20:46 -0800 (PST)
Received: from [10.60.206.224] (196.153.128.77.rev.sfr.net. [77.128.153.196])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbeb700675sm29826375e9.5.2026.12.04.04.20.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 04:20:45 -0800 (PST)
Message-ID: <15f3d409-b90c-4fcc-bf14-167b25af2703@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 13:20:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] hw/virtio/virtio-crypto: Validate control request
 queue ID
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: "Gonglei (Arei)" <arei.gonglei@huawei.com>,
 zhenwei pi <zhenwei.pi@linux.dev>, "Michael S. Tsirkin" <mst@redhat.com>
References: <20261204113924.2038677-1-peter.maydell@linaro.org>
 <20261204113924.2038677-2-peter.maydell@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261204113924.2038677-2-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12b01f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IQ6KZ/e+kiAnNLEYD3dqHg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=p0WdMEafAAAA:8 a=69wJf7TsAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=ehqL1cXefz1Qxclc7_sA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: ZQbbs7DG0G5fDp5CP0Zq2mSU8X1vTF18
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX6P23aTXg7DRz
 dcP42Ong1vtOQ4cH0ftNteiKsEsqeBte68KxWkhubKMWFXv/DheX86ZmIr/UO4VAS/XCapyWxtd
 bVBBqSeA9d3ofGDE9JVoQ7UzvQ4h8fwelC8pyBJFP4aA6NkKSaasQ3Dk4hZC2//voKq3L+YjLcy
 5buEha1/Ggr6e54w3ZlaxMRDlZLojDCQkTqwcfJSJ3KaaL6weD1GlchSi88txLkxBSy/TK4p2Sr
 /Y8I1axqjpkWTWsSIWoE9kXKK9InXMjGiAL3O62/kcyatIhWxKRBoKQDmyPGpK8WZqQ/kFx6VA1
 hz24cDxKO88d5Z+PZdHa80y1JMeIf8MTqb8idn42FC3APQGWIeF+BZfciUoV2a0oDiJxKQ6s1QX
 A1kryzZr3sUct9kPdM6g/fUpi3eb99kp9nEmZ+0HMZBBbmSsUYp7AaLcook/rEVPCdxlYlmXKB6
 40vWG+p80dCrTRYcUHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX1XaB2t+fuUtG
 61Jt1kzbYf06jQdYWwSK2zQA4aYer5e+7WA8KZlmwJYo8JV5EOKl+qPGJgtZuq4jmJxDJUpHCTF
 CJ+yOVuxlk73dgWUooCGOvPdt2Wb2Yw=
X-Proofpoint-GUID: ZQbbs7DG0G5fDp5CP0Zq2mSU8X1vTF18
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040048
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 4/12/26 12:39, Peter Maydell wrote:
> The virtio-crypto device processes control requests which include
> a queue ID from the guest. We weren't validating this to be in
> range, but simply passing it down to the backend, which might
> crash or assert. Check the queue ID is in range, and fail the
> operation if it is not.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: 59c360ca42121e6f ("virtio-crypto: add control queue handler")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3625
> Reported-by: huntr bubble <https://gitlab.com/bubblehuntr>
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   hw/virtio/virtio-crypto.c | 16 ++++++++++++++++
>   1 file changed, 16 insertions(+)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

