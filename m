Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB111606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z7S8H+ca;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FAwuboML
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfaCu-00043n-M9; Mon, 21 Dec 2026 05:01:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xfaCq-00043L-Em
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 05:01:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xfaCo-0002ba-4r
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 05:01:23 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL9ncwQ1657046
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 10:01:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Qes1kLpzoSkV0CQ6E/sTFibdcht6NVGbb1Pnvxvr4FQ=; b=Z7S8H+cabi5Rb3SP
 9k03kmrOZlExIQr5Rpf4mOHN3Bz0BSf2tU39lwWaQ+uu29uMv/jM086dNIoviJVw
 /oLtRlRe2DjShjw80Gt0WtVe/2fvcEuSsETHgU7+SQHNzXgWLtkM6mtf0ObQdns7
 4qX91/yQZh/IsM4jrPrOEzUncbblBnJnZeKussNsz9P7qj/N5dL1dSmrQnpyYXiD
 +maEzO6pHiY4d1vENwgCy85jUWyqcydFazBJbZCZ/Itr+o+0e/ofqbS6rppnidmH
 aS3FGTW6ptDHKvsoGfR6G/V/GoLeQe1IpO8sfs0yFW9+sP3RfGvGS4OD9mS3fr69
 2imvCw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xg68b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 10:01:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so881877685a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 02:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797847280; x=1798452080; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Qes1kLpzoSkV0CQ6E/sTFibdcht6NVGbb1Pnvxvr4FQ=;
 b=FAwuboML9TOpeFEa5ke0mFd/q+FyliXFlU9B2ahTcUIG06nhfGj+ilebBFJkuSRYn7
 gva1u5m8qSjGCMYWuAkAUp0CUoRu2Q8cPlaamZbdssSxAyvmdY54qwmLFs0XwLbcIoHR
 BYfF/Dzc/lGubtEVLyqCng8ZpEVrfQ9alRnyv9o/ju8/dsHgKjKMXwCS7fBwuKok7cbe
 jO8nopgYstSXy5sfH6Ugrxroii2VcH8LIzoVG97GevVRF+eZmEVPW7hmtaVVMuJOKaLy
 EIGb2q0kOV3CwuHF8/fG6jFMWtpi+qDOJrP1HGtdhM5vMZjkD2/AUKh+RzZAjGDp5vSS
 IqZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797847280; x=1798452080;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Qes1kLpzoSkV0CQ6E/sTFibdcht6NVGbb1Pnvxvr4FQ=;
 b=js4pYx05KCMYGeDKv8Lz0eNRyzeXwAJykg8OdoIzweDWSHlSh9GceYY4dWvwXcQ02A
 jl1EkjwkDXftAQs38etmQjpJ34hx6rOAwOqCJC0L7Zz3Xzt0EeC/V5mkabb0cpo3mZTB
 0t/CNXZ1ve0SKNBOlhownVi9CuLShuPa28wTVdZxXTiXIjMTiC01uOYtJZjYAyuX5SL3
 7dZyiwMXgjZ3lQVR3QsyHkI698elOE5hR1qDmEVGgfq1ztaGJhhaFNwnmwLO0qhZlLz/
 0QA4GMX4K7/P314BvD1g9AUlD8o2WpojHI7PKXQmZvoKvKR6FAH+Z+u9sxJP3LGwFv20
 l67w==
X-Forwarded-Encrypted: i=1;
 AL+hErHjJu7CBYTq3mrILCffDVGHpvKjCErP5S3AkSBBghh0g4vG7fe5lwl6of8qVCfpH/5ItXXTuWWlmrWB@nongnu.org
X-Gm-Message-State: AB4q+uF29DPfi030DlMEdeZwIQCDJrD/qagyh9yvyZHxDuPolT129aJH
 uBSsEe41DmtdwI0fYc66v11OcU9FQ5lKzsIViS84ZxezV2WQB+nkZeNIGCW796l6VSS+mE5d8/W
 ohVKTqf6NKoccuHwMiLyjhkOaW1HPO0GFikHxOC4+flMn/q8YOpbULk3+pw==
X-Gm-Gg: AZFdTZeJyKMWY9aFynKoRyE7HvR2UNqd7L6Jj7CrfXxJ0eKnvz6N74R6hrGc6e5zVCC
 dtA25xgU4OwZCfwR0iv2StAuCOZTOaWg2Az2xFRXHIBKcI7l4euCL3HmJy1/RDwxKCW4jFph8B6
 PbRVSzFvmfSr+VaLgMBH+1g/u9PxJfU1F5mvxNmDRd35kpAO1YJMhWoND37/Prod9z76Yk7zsZy
 VpXb1+kyPZ7Eg522By8vLbNIrSTDE9USUxXv9bA1IPcl99Ra4vXXBpApM+WLCOeLasEn8uw6ImV
 mzG9w29gnGJuo9PimTWJtlzEAmqu7azY/m4Zo3kGeYZsmMkUYieFAUQbJbQzhzCzf8XGrNPK3Fv
 7i4thmW5QMUQuITNYJWv+UEyfi2fTBS6XuQQdShiYEsu1qfCUA2JcFp1GGnGuayLPUMOIfc+40q
 p0DBjLocaB/FQTILDB4g==
X-Received: by 2002:a05:620a:44ca:b0:954:517a:57e9 with SMTP id
 af79cd13be357-954517a5855mr394061985a.21.1797847279613; 
 Mon, 21 Dec 2026 02:01:19 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:954:517a:57e9 with SMTP id
 af79cd13be357-954517a5855mr394057285a.21.1797847279142; 
 Mon, 21 Dec 2026 02:01:19 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19e0307sm15629306f8f.43.2026.12.21.02.01.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 02:01:18 -0800 (PST)
Message-ID: <04985c29-2bd8-4cbe-a873-e580f042f26f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:01:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] Harmony fix
Content-Language: en-US
To: Helge Deller <deller@gmx.de>,
 Richard Henderson <richard.henderson@linaro.org>,
 qemu-devel@nongnu.org, Keith Monahan <keith@techtravels.org>
References: <20261220042304.5127-1-deller@kernel.org>
 <74cadb91-1e1c-4ecb-b9e7-aa9a6daf392c@linaro.org>
 <216e7d68-70ea-4dce-ad4c-a10825793c23@oss.qualcomm.com>
 <f5fbc3a2-7f5b-4710-98fc-10a820042bc7@gmx.de>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <f5fbc3a2-7f5b-4710-98fc-10a820042bc7@gmx.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b28f8f0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=NEAV23lmAAAA:8 a=ID6ng7r3AAAA:8 a=2ihVuY5fX-zZcflGAeIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=AkheI1RvQwOzcTXhi5f4:22
X-Proofpoint-ORIG-GUID: 8rFk1_hyE7gzBPaeUVQWWt3JI22USZKJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX234TxTzoJdkd
 uAcEjrfJUdhN9fLU5HVhcttS+Ub8YX3F/ZbEXjiZHxAlp1qBwIlA66iDJECfD8DrCUH/CTI+a2B
 B78+JbYs0YLunPXRLX2Ve8KJuUQvlswCNdTWrMJyh7jp2cX4IvPI+BUj4agqgwsnndoosGVw5VR
 wHy3sDqhIa0rP3AtFCAR3IPQTD0h5XNhS8wZkxNTKbWYHqL9Yb0x8m5YnpVHnVVJC+A1ym2qtt1
 mHhWVHeUN5oQPbNVpFTjvcCGNag5XkqCqh0vvT+8nQjlNrrH2iUy4+5fH2KskksUHYXDMj/ypqd
 lkHmeJ2XS3D2JJ7g1Rnr68C7kbjlrvsbe+OP+CRw+fd6HkOB4D10miYk2NcqmB95LQiXyFur5ip
 hXcNE3QNDC4fz+Z/TJu3ApGp4ll6sWf11ou0NRaZr5XN60pu+2LYM6FBPxJcETImE0BGhN16jfX
 FiJe2Wib07dYcRbYtMA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX+sjkbmch4rQi
 1udTntoikQXRn6Ldi58h6E4l4XQFeQC47vuHpFzN/znN9H85TZEvQc+dziICwMpfWyUhil82Ahw
 q33LWa4Tfauh2MPG9j/V6JJMp2icd4A=
X-Proofpoint-GUID: 8rFk1_hyE7gzBPaeUVQWWt3JI22USZKJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026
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
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/12/26 10:37, Helge Deller wrote:
> On 12/21/26 10:12, Philippe Mathieu-Daudé wrote:
>> On 21/12/26 09:52, Richard Henderson wrote:
>>> On 12/20/26 15:23, Helge Deller wrote:
>>>> From: Helge Deller<deller@gmx.de>
>>>>
>>>> The following changes since commit 
>>>> e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49:
>>>>
>>>>    Merge tag 'mkulke-pull-20261218' ofhttps://github.com/mkulke/qemu 
>>>> into staging (2026-12-20 13:22:04 +1100)
>>>>
>>>> are available in the Git repository at:
>>>>
>>>>    https://github.com/hdeller/qemu-hppa.git tags/harmony-fix-pull- 
>>>> request
>>>>
>>>> for you to fetch changes up to 
>>>> af5b7419dc4dddfa826159edc3b50a6ffe48709b:
>>>>
>>>>    hw/audio/harmony: don't fail without a sound card (2026-12-20 
>>>> 05:12:14 +0100)
>>>>
>>>> ----------------------------------------------------------------
>>>> harmony regression fix
>>>>
>>>> The new harmony driver introduced a regression in the CI for s390x.
>>>> Warn if the voice can not be connected instead of erroring out.
>>
>> Maybe use review process before pull request?
> Yes, that would be beneficial.
> Can you describe, how I can do that?

This is described in our developper documentation:
https://www.qemu.org/docs/master/devel/submitting-a-patch.html#id21

You are aware of it, contributing since at least 10 years ;)

commit 8cb762fe013a4368fc7aa2eba27c44033ec310e0
Author: Helge Deller <deller@gmx.de>
Date:   Tue Dec 6 16:24:03 2016 +0100

     linux-user: Handle TIOCSTART and TIOCSTOP

Anyway not a big deal, I'll stop bothering you.

Regards,

Phil.

