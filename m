Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB96606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 21:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B5BwClCI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i/qzoXoM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYVD3-0005Q0-LL; Tue, 01 Dec 2026 16:16:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYVD1-0005PC-U0
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:16:19 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYVD0-00014Y-7p
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:16:19 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1JetmP3566575
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 21:16:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 U/0F3TOXnK9V7hQiC9iIAoyXgua54ECljol1DCDDLpQ=; b=B5BwClCImz0N8mHY
 BuHJqdn+OzWuzG2YnvCz1Pp5ixDKlboRwwI4pEF4Rer4i8ZLPBvCofkDA15LhD4o
 gd+R5D11jBiZd2CVe/67GDIe7LYpK9EstB4RARCMmqrk7MWn94EOjI+v+qnnZqo8
 zd2x/p4u0T0yvK+/PA59aPcCNB4naGVX44DSl7YCJWsYr9a1Rl9N6mXaJxVv5byP
 ueyBCSMVpyGC2vxgT8qAKC5HwSuPMSdkTLWG98HaIehXTzWMyX9bmFn9eo0tjstN
 wZw+VOccrXaMBn9lNdU5oYEqCsEna2PPXgtLeQA/zX0PVGjfRLcMJs+JNIiXGJ7q
 3VuRiA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4ky8a2g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 21:16:15 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-5eac42e83e0so2267548e0c.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 13:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796159774; x=1796764574; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U/0F3TOXnK9V7hQiC9iIAoyXgua54ECljol1DCDDLpQ=;
 b=i/qzoXoMzo/yCUIKBiRkyxIZ/BLbBa7s8YBQ58UFELEImIU1Fw0blFak/lKOlAwT2X
 pPruln8QWaotQJERu5Ih63kcj0KQ0v/qUNVS+ZXFkXF0Dk+NAp6kTFke88bH7m67cGHS
 +UipaQOryxGSA1SfPOZQdx551JYeBf0hFgTTHvQlRj04PXWB2/FNHcNaPg6uRnkklyVW
 NHxYnDzlM6Ad7gR3d9Kkke5tDxhukGWSEFPcDFUFvUghB+TDyhtU9vVuzIz4XnTJSiOQ
 sWbEt9z4r6sdAOBB90NCTVjHSvMFHaEI6QBGOt6WtsRy1yKJXq0pmU/knzi8Wau2bwGN
 eMlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796159774; x=1796764574;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U/0F3TOXnK9V7hQiC9iIAoyXgua54ECljol1DCDDLpQ=;
 b=iK4VRXWWgZjP0tha/TuwLaa9SVsFgV9N8bNmYXbXoFCgIcndDF7fN5HTmKVSpeBLrS
 um3K1e4ILEtp16+5BYHXK8ttr/sICQuU+HBd9khH+goZSrdad5DOEtVLfPogYhtYwTig
 Fnryw5SclK6wrxOxRNxxFrxLpD+wR/OcXSAm9gn+4ICzAGPNetfKtlTh70eX/kdy976g
 bnHIQjOtsyEm+QcTi0oMqzWqBSZJSwrbYQfFfv+peLUVPhn4zNsVsqtG3d2TS+fAR7J6
 GUx3Ishcc/miZ9Ez5AcI0pJVcL6THoZgaxXYqVAdSd5PfPpmsvQLMT37BFA/a/OAQn6I
 fkuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF+MeBYN4yWmVpoLgaKST7msxUJ8bER4Fw1/UaatzQmguJVsqa3i+2r6YpnC7Qteq66Duy4NgdcE6yB@nongnu.org
X-Gm-Message-State: APuU4Z+uiq0wcV0Wfkvfg5PXRglyTgR+t6cW0gb7G6MD+NrdqRmvUHWq
 Hxe1PqPWgTxi0aQZMEBpHq8g+EkrVqMlFA/mRTQIfS1xgK4Hdj6JjoVt619YHkLm0NToD2WdoM6
 getyDYfJoxZK58DcStMFBNCZDF2uDy7rb3vUZakdF0AxrYYWTnNyjFJ0BUw==
X-Gm-Gg: AZFdTZeb1cLi2gentLiKxA2zGe3tCZJlix/kTMLYG0gKSEdktYea9bdlbQNLYmN3yrS
 /exME9HmEoOkEP+u4aUUxSmen0931dpfa0/vYfQ6EA36CyK1ROBBqUbos/epltbJcTL9mYsOU+x
 urbspJY57bioKdYII2KYbU52clGhvrM/hoGbPJ7bKTXK6lBQCY046sbn4hwBuH1fovmhlVfgJW5
 6gQV/v4WxP1WoTQ81ytjbVzKZYbMzXjeasvLWlJe5+zabGJxbHgcEMObyvoEZbluHkeYix+J26u
 lSWp/wQ+efoa63lf4Hr+wCnCjaSop6owLFc5EuJL37zZ0RETbxzp6hSi7gvGUFK7DFleg3+Wtok
 c9qS/Oo8X6WwyML5J/YymCyxa6EdXS/Egk4uA0RarBgCb9Togt+4NhIiZmz+J7QQpQSLeukTQHg
 C5QprhfINNiGjZAN0uVkw2qJRZCzBpVg==
X-Received: by 2002:a05:6122:792:b0:5c7:a9ee:dcfb with SMTP id
 71dfb90a1353d-5ee8aeb7fcemr26209716e0c.5.1796159774581; 
 Tue, 01 Dec 2026 13:16:14 -0800 (PST)
X-Received: by 2002:a05:6122:792:b0:5c7:a9ee:dcfb with SMTP id
 71dfb90a1353d-5ee8aeb7fcemr26209660e0c.5.1796159774079; 
 Tue, 01 Dec 2026 13:16:14 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b2c5sm1010210535e9.5.2026.12.01.13.16.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 13:16:13 -0800 (PST)
Message-ID: <4e6d19d2-4d7e-45c4-9d2e-7dc517ea59cf@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 22:16:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/tricore/tricore_testdevice: Drop empty legacy reset
 handler
Content-Language: en-US
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: qemu-trivial@nongnu.org
References: <20261201-tricore-resettable-v1-1-784df2009941@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261201-tricore-resettable-v1-1-784df2009941@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0f391f cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=69wJf7TsAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4NCBTYWx0ZWRfXzHTuESfE3YEb
 nswuZEVhhRNkB+4Milo5SOiBjIyvB6Mp1zO2rwOuF8wJN+fn6mb9SwBl4DQs01Ym9BSKQljjVC7
 M8Us3VliDIEFTkxkmHMZDdopVUS8S1U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4NCBTYWx0ZWRfX+F4BE1px0Yev
 WK4tqwV7OX79NWr/SEAwjW/Pfde2HFF33H9zFsV7/7IQ81C6jqozQcv+/oQPyFeVgkXmFzxPi2J
 nYk35rIAkOaE6PwDAT3at9w3PSAP2GNNwbpfGZZ7ipiJLY0Dp8XsG1dpXIq/IhTpsGwiW+gczKy
 RSVX2Fq3lLUK/sbls3By7nI6YkSaGkHhqt0ElcozDc0MSwpH8h9pwPbGmKLJS6dpEdfQKtKANU4
 D3nfoVRnTpexVJpDop+UBlthaMDLyguJ9UBTvJwNkcY55aBUv6LjUV8BWwT4VPrfU0cSPWNMe3T
 k/Y58QQHAEVPdF6uo2zyWu4s6Klf/HKeFzPCVV/TxdsdKNu1M02JyscM/qEztAZ7LnkPVZjP0l2
 Q0Pfv4XSe5S/p/7303qYie/SiAAU8EtzPhvc1HkYpprcf4eKnCAeIbX5k6BCu+tDz9tBwWplrof
 Ni44Y7eIbDreeQlzB+g==
X-Proofpoint-ORIG-GUID: 4g0kL0Z6uk_O2FJOWV3eszEJE3VVYByG
X-Proofpoint-GUID: 4g0kL0Z6uk_O2FJOWV3eszEJE3VVYByG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010084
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/12/26 17:06, Oscar Alejandro SÃ¡nchez Lucero wrote:
> tricore_testdevice_reset() is an empty no-op and TYPE_TRICORE_TESTDEVICE
> inherits directly from TYPE_SYS_BUS_DEVICE which does not implement a
> reset method. Remove the empty callback, its legacy reset registration,
> and the now-empty class_init function.
> 
> Cc: qemu-trivial@nongnu.org
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>   hw/tricore/tricore_testdevice.c | 12 ------------
>   1 file changed, 12 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

