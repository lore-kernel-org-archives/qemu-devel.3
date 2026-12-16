Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFC8606A32D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l1MZyc1f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fCxoDmDm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdte5-0006ev-DW; Wed, 16 Dec 2026 13:22:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdtdu-0006W8-Hb
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:22:22 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdtdq-0007MJ-PF
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:22:20 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFp4A81970303
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:22:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 IQzyTgo6p9XozW8Icmq3ON7PxqsxIdf5GfIbnMV/zVc=; b=l1MZyc1fr0sJBJVk
 JxEOFiQftmJrlKMBhoHT/kV4o5eYlRzpVUy2YRlZfCfp/PjdgSM52Eo5yTYcSaGd
 TDKYpqw8n586R5iALWXnrNPkmVsxhvlqraIJG092L5HueiY6IEf/6wL5cy7F2qZj
 erTRlKGCnm0hJ/HY0YXilpnNOC9YGrac1S1/yoQyGBPxOO3irZCVxJ0lW+me6Xec
 y8kn4zUTCQkmBKLIw8L8JO+t2MR+zDLPItGPKM00to6LHvLVvgXhnEPiwWchdLkg
 kTIOZ9a+v6FYvn+QIYsEFzqUfNuv++R0AylxcCivTz+Rj/p/g5LwnE+J8awflrE5
 fERUWw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h12fa-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:22:16 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386a65fca25so2806152eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 10:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797445335; x=1798050135; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IQzyTgo6p9XozW8Icmq3ON7PxqsxIdf5GfIbnMV/zVc=;
 b=fCxoDmDmGHp9W5yMBLteV6Txh0eWsNdEFiAHhoOL8RXR6jTkFwTrbaQpbvg4lzRysW
 qqtODNWPyoUUCjdQkt28QurN01Ve7Yhx8bAxjn97+PIzWvNiUK+gH58U7b8DedMq6zJ+
 btECXmwMq0S8l7PC5M3N7t0pAZsiDVwKFLFVj+hgQvjyUf3F79y3y536i2FvhVB8uwFP
 7DMJdMSw+R6D6myEk2eVh/ivhzxsk7tE/nFVHwV6hDNJ6a1NoXhBqqzY1Ekj8U/p6oN4
 mh8RlVafz+Av1hGQQQ09CKpV4gtKyc1rHSJUIW7g7/NQKU/ArLfhtkt6cGAAleO2ddny
 4cUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445335; x=1798050135;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IQzyTgo6p9XozW8Icmq3ON7PxqsxIdf5GfIbnMV/zVc=;
 b=iLyl7qvudNLDcXR1uDB8CyKx0vG9bXLBgFaz8LX9sg7OGqX87qHhEHtw97bN+r3gy0
 2B+3F0qols6/T2E7FcW4FIZxF/I61zl+VEOnOBwUM4goL0pJquIngW6m2FzW2Nwov/6T
 XE5cY866wDC+65RPJKBNRa/Bn72LhV16jY09hp1Nc19b5k4tPXqkRN0sZluZM2MiWOGC
 AZZqjkf3xZVdxmmG60dYMdGw27u6ovbIU2I+he5j6ppMOybAikY7vSxTi7x9LJVv4JBg
 X5zaUt8g2U2OZEgnRlbcIIUPoR4hQ+F0SVQ9o2kIqRlPYr5dUh9P7dEGqUI+LhT5lJcV
 Mw6A==
X-Forwarded-Encrypted: i=1;
 AL+hErEaxnLmQcHL13nzOmYW6JF2CBk134r0mqmdKVddVY/eZiFxrzxYG2/+bsu1cUxcvIuE7GAkViILHxo+@nongnu.org
X-Gm-Message-State: AB4q+uHrUMidlixfLsS6JnFDxad39xilZICsC1FbvdnJhZWOr1qPaJCI
 J/UcRLoMPxAtTqD4xKfnWCG0fhDfi8GHfcBYOjadhZ2jQUIy0yhbWbk7HRnETKdpmfdFT1T7MN0
 3QdtBwJpOW//on1ybslLl44VjYdp8MPVeXEG05OZV3SqC2jQ55BLNVBWMTQ==
X-Gm-Gg: AZFdTZdF8eTbagjdbI7WE/qGGv7f0JRpU3D0RFWxt+UAS8JqhbRxZaVI1g5c4YzQX0B
 0r7KhSr0wjh2kFOOgV9QGQdoibH4Vy5hCbxNvIvjdUuO/sUPYyBRuVqpbwSXPSHbmHul44MAegC
 dHtDkv9Fe7dvfFIrHcblwzCNojuHrOh7X3hQO9dwG6r8L3UUIk6bfGxI0V/qdFuD1TZX/0VtPB/
 8jEg+WUHbpvMQJDPVqv6lsY54vrepq8FF5Fm5RFQyg6V48o+mEFTeyDM+tULsaqMjlH2xvK3VhP
 UYSvnxQaMc+fq9qtMWO3QDE5YbJJ8D+pV3nA3TPvcJlN6y7zRpzfwWHGyWdN1CGlxXuy3O7HqV1
 sSBX5uJI1sLkoZ3bInUeRLZMDGLSRRQV0QPDFn0mjYkePneHc71Ox3aIQttPTduQr0XKCA6YULm
 IBLXKfNmkBm6mMuL8B8jQWmxwI6yR6mCED295w1Zl7O/8TqjSXUSKstg==
X-Received: by 2002:a05:701a:cb96:10b0:1b5:10cf:c402 with SMTP id
 a92af1059eb24-1b8ebfe4945mr2723997c88.10.1797445335249; 
 Wed, 16 Dec 2026 10:22:15 -0800 (PST)
X-Received: by 2002:a05:701a:cb96:10b0:1b5:10cf:c402 with SMTP id
 a92af1059eb24-1b8ebfe4945mr2723971c88.10.1797445334672; 
 Wed, 16 Dec 2026 10:22:14 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841d92absm12302855c88.13.2026.12.16.10.22.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 10:22:14 -0800 (PST)
Message-ID: <16af7090-ae23-4c9f-b226-ed6db5ba28f2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:22:13 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 46/49] hw/s390x: define an interface for declaring
 "loadparam" support
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Markus Armbruster <armbru@redhat.com>,
 Yonggang Luo <luoyonggang@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261216154249.1633998-1-berrange@redhat.com>
 <20261216154249.1633998-47-berrange@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216154249.1633998-47-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfXxPFuNGtZcjNF
 fdNmbbZoPLkWCpHI/X95Q2KVxve3d63qebUMkJL6iZ3e49VZt6t8GfrG3G/MuyE0Ra6iiW3uL6v
 wkvylok+VKWz+O0qHin/AgGoCkIkTTaOK3nlMP42SCTwD2CO8xNj6Hz9tB0God59gtKMLQ4km8a
 QH24tXAPs8Eq4A1Kf7frWJ43unnplzP3kRF1u0U2K2H708tRtqOgDidqTGtImkZEtPtEwf40oSv
 Pore+Jz+yccMVzNg9U6gKEgJhGzwiMW4UEPIGAe+ENvz2siQPj1qB7J5ylGZoBZf0RcXZaFsGue
 oc6+szT4O6PeHg6Pm8HKxoSkJV7JaZHnhYp051gi3OpbMvgoFW06OVrZIWZxZRze4+6bAAnwx/o
 WCalDyOwrV+UKqqj3Z9vOO14iS5QIOhA5ciFLYpOeKasvugH9cNftj4uoyhFhuFbGavFQXYrMGj
 o+bWZarMBbZxt1zu12Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfX2r3Efb47CnHm
 w6x5ypiR9DdkMg9FTa+tcdOsoEAe0swZPezR5Oc7ycKBi53mdUZXaKGpOZTT7WWNW0Z3WoYf8i5
 JxL83viN+xGLM5f33JW/lUUkQ9udK6c=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22d6d8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=Lb-t9q1tC3BXPDdWUL8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: bOon57QhKGy5PRAtA1ZLC236R7D6XkJw
X-Proofpoint-GUID: bOon57QhKGy5PRAtA1ZLC236R7D6XkJw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160073
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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

On 12/16/2026 7:42 AM, Daniel P. Berrangé wrote:
> s390x firmware has support for a "loadparm" feature which is a way
> to declare which kernel entry a guest should boot, when many are
> identified on a bootable device.
> 
> This can be set either on the machine type, or on a bootable device.
> 
> To enable devices to identify whether a machine supports use of
> "loadparm" declare a TYPE_SUPPORTS_LOAD_PARM interface that must
> be implemented by a machine type.
> 
> Since the interface is essentially just acting as a boolean feature
> flag, its implementation has no methods or properties. The machine
> merely needs to include the interface when defining its type.
> 
> The load-param.c file is added to system_ss, not s390x_ss, since
> it is to be referenced from common code that will be built even
> if the s390x target is disabled at build time.
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>  hw/s390x/load-parm.c         | 23 +++++++++++++++++++++++
>  hw/s390x/meson.build         |  2 ++
>  hw/s390x/s390-virtio-ccw.c   |  2 ++
>  include/hw/s390x/load-parm.h | 12 ++++++++++++
>  4 files changed, 39 insertions(+)
>  create mode 100644 hw/s390x/load-parm.c
>  create mode 100644 include/hw/s390x/load-parm.h
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

