Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6224606A684
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VVt8Atmz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJ+oY7uu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfZS2-00019x-2U; Mon, 21 Dec 2026 04:13:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xfZS0-00019l-0H
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:13:00 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xfZRx-00051f-5b
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:12:58 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL8jpWs911397
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 09:12:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 uDxV9HENx4lQuEubf7gfnCDCraAOXjssqZzU1g9t4o8=; b=VVt8AtmzFRmo62pW
 GHno3C94gOq7UR/bJVutPit3RBWjRMX1uDKY/Y3mTo8KDSXXtVa+HxizpRfJrzyv
 UJR+MHuD+GJNAHmDCtI86zuI/dJ5yqIXsS8iAdDNuqxCu1nvAxNOCMsMyFhGfID/
 WvHeEyi3STC9QIcJhw8v2SGI5t33dYtWoLLlSfrNyBHVxXySemSUf65VsbkwjfIc
 /Cb6U38pPvVoPoXkin39X+EIMD6vRf3L6VitskFUqlAZRbwRbxQEaxTAMXBJ7+q7
 ynqWfKEUKdQ4isXtcy+omBBMcAQTTc9tm4sAxUNwQF+bT+h/OJNZTk+i1o6WYfQM
 B0KExA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx83e8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 09:12:50 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-95446817e16so134020685a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 01:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844369; x=1798449169; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=uDxV9HENx4lQuEubf7gfnCDCraAOXjssqZzU1g9t4o8=;
 b=kJ+oY7uufmymb9iuz3eHBtMoAZ/E2SHLk5ul4a3L85JdsM7xcE3upfgzS4uqckJgoE
 ZCGjzEKxjQCW6DlorWyNjVuXeU42PqZxrqdC5oSwelWVlHplQZP6/3sIHp3oOEsvduOB
 JD0JBmmdnS6y7Tgp0Km8fLkHbaon4op1ejUxVzL5lF6RpmDzgjLhojYKsC66UUYS4wgP
 o+MQ3QqI3PcQUEfcQcZIsdjssGEF6qxeD9YDNC/E7zJcVLGX4vxmKJRyvChyLHSlNo3H
 bZtwZEIfqKh0cPHWiT4BteM0Dj5pD3kgr/WA0ZE6eOzyVwUHmkAlsvi5RkVHLOH9eitd
 i8Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844369; x=1798449169;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uDxV9HENx4lQuEubf7gfnCDCraAOXjssqZzU1g9t4o8=;
 b=MvyJWrPFwK1GBuIaNaLlMuxJG9AvVlUS7mOneVEbRP/H4mm7Nz8TeDEjUmkAJ4IrMX
 M1ssuJHeerwoEDqfsYk5+Vat0YNjDp7M8zDDMTeB8JqS6V/uVesm8j+G2eTUbaQnt8QB
 bskiGWgWM3aGj86PHctC2oCOY07tSbKz+dZlNdAuEUapzsM1BNnL7RsKdslQVWKMukLv
 BUbj7M4hrZO069BXZNmO7mkKWM3ZQxOCEd2jLJzLkWuVnYhJxf6i+XEy0pBM5xK3NSjn
 qHGsPpRN63FrrCOmWcGJlI+ZoLpDpE+A1qiNVvftpWylZK8bncvLFQsq0YSW6kiebwiG
 Hk1A==
X-Forwarded-Encrypted: i=1;
 AL+hErHB5MR6QasJtlZGbLG4OwYGl9Ba33ZBg0xqEMzUbeYUzBbICUqwR28ixCb93xTTLp4KUM1bZIQoZwU9@nongnu.org
X-Gm-Message-State: AB4q+uFEJwbzRROdbCgJM6cQbkMHAPEU+2NhJfzuaBxSGYa/TwN+kRS+
 NIBrZtCEXIvIF/juC5EtygH8MZ9T9wIo1XyMF9W264aEw6wRclT67S03iPPDTI5szRG16O7lc8E
 XAr+rU8J0taHt2V8xsvUBTiKjQJaCgvyliE94G/OYkSJuNPbSZquzj5N4Tw==
X-Gm-Gg: AZFdTZfbqZO6FKHkNu3/Tg8C4CZKu/Ay3xZyIBmmBjgyN6dzjcLG922ixbkP14Nb8yv
 rUjLOg8xbggRjQaPiHlG25TtvnDaXAZ3KsYClCSAHYhK2MYwF6Xq8RwKS5JOj13nY4UOjaHrSU0
 fRsnLdBf32KrLwCG1cw6Fx0ONaMCVQNKRrBcgx+n2IK2+Ie+uc0cF5Od/WGKloAvLQqu7Gn9jtS
 /cEXIrQw6Pmbw2nPEzHMW6RH3bSw436+/di+Tmx0HmVx4zJhN5bKKFbkO3gteE63IdNa771n837
 ppWy6UVn18Z40yg/EC2MVibZVK1wB6OQBTQCct8HOiweCrzeRYh8bYCtVJFcqUmLAIF0AqfZhxY
 ce522AMQBtkKo4Ui7mm/zkH6wRmPBG0GJTLpT6n+OANwZ1fXgSliWKwHAXru7O2oXTX4OZyq5kC
 lXQWP5pEAWjfoItjI7Aw==
X-Received: by 2002:a05:620a:1720:b0:93e:8614:bbe7 with SMTP id
 af79cd13be357-951da0ba35bmr1318307785a.12.1797844369406; 
 Mon, 21 Dec 2026 01:12:49 -0800 (PST)
X-Received: by 2002:a05:620a:1720:b0:93e:8614:bbe7 with SMTP id
 af79cd13be357-951da0ba35bmr1318306085a.12.1797844369012; 
 Mon, 21 Dec 2026 01:12:49 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm174933755e9.3.2026.12.21.01.12.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:12:48 -0800 (PST)
Message-ID: <216e7d68-70ea-4dce-ad4c-a10825793c23@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:12:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] Harmony fix
To: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>
References: <20261220042304.5127-1-deller@kernel.org>
 <74cadb91-1e1c-4ecb-b9e7-aa9a6daf392c@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <74cadb91-1e1c-4ecb-b9e7-aa9a6daf392c@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX/s933h9ZOxZ5
 i8jDjlAo/K3JLBqRnnxXM+EHHSu7Hrf134ECfYEbFag7ZvtEzWsY2F0XtqPOQh+EejSIq9DebCB
 +klFGcsYMJ0RHIKAQkRnwGVpdSG0Ydw=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28ed92 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=NEAV23lmAAAA:8 a=qGUJv7mcpuSyTIuIk5kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: uFk7uykXYwAoa_ld5GW9ZZNAfrZZ7vQq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX11VWulNveYS+
 mRVL9KicOagrU/rrvQbQ+9Gc9lHjSmXL6m3KasSojIpvF4eTA4hJGrA3M9p2cszwKVVid0TknnR
 3A2hNS1WhKq2wn3H/G+hSqH+NDpPO/5JThxMNdP0GNv0qQBswX1zRl4FA6rkAjXUpXjQNdAN19O
 J3EdtTXpEkrl2dBHKE87tFy3D4zWvBLKE++5SXfCFWdRpLh6CI3GFf2exWk/y0MwXw15CWqQv7O
 //a0KA1j+IeYdm6vhAhiiRwPBDjx4kmLCVn4k8BUpxgdBEXAtruzFBsmYg4kZd3mWhwkjHKwuvu
 GAmm2NAhckHUT9aMy9HaKwYn/jFBbw8wW4o5y6DtnGNRElyh9umUjmGANg49YFlpoR8QAm8qHSP
 q1uZliaBKlEv+RMKk6t53vzeF0WokHe9SSA1w8SO9m8alqwP8YqRpaUTVVlM8p7Q6thsEN5Lt3A
 fZE3enyg9vfD8HTerrw==
X-Proofpoint-ORIG-GUID: uFk7uykXYwAoa_ld5GW9ZZNAfrZZ7vQq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025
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
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/12/26 09:52, Richard Henderson wrote:
> On 12/20/26 15:23, Helge Deller wrote:
>> From: Helge Deller<deller@gmx.de>
>>
>> The following changes since commit 
>> e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49:
>>
>>    Merge tag 'mkulke-pull-20261218' ofhttps://github.com/mkulke/qemu 
>> into staging (2026-12-20 13:22:04 +1100)
>>
>> are available in the Git repository at:
>>
>>    https://github.com/hdeller/qemu-hppa.git tags/harmony-fix-pull-request
>>
>> for you to fetch changes up to af5b7419dc4dddfa826159edc3b50a6ffe48709b:
>>
>>    hw/audio/harmony: don't fail without a sound card (2026-12-20 
>> 05:12:14 +0100)
>>
>> ----------------------------------------------------------------
>> harmony regression fix
>>
>> The new harmony driver introduced a regression in the CI for s390x.
>> Warn if the voice can not be connected instead of erroring out.

Maybe use review process before pull request?

> 
> Didn't work:
> 
>> 1/9 func-quick+func-hppa - qemu:func-hppa-seabios                      
>> TIMEOUT        90.02s   killed by signal 15 SIGTERM
>> 9/9 func-thorough+func-hppa-thorough+thorough - qemu:func-hppa-openbsd 
>> TIMEOUT        90.01s   killed by signal 15 SIGTERM
> 
> 
> r~
> 


