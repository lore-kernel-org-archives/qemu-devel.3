Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F4B606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGgNsfjV;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwC+Jfl1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xazIp-0003m9-2P; Tue, 08 Dec 2026 12:48:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xazIm-0003ll-1a
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 12:48:33 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xazIj-0002OU-Hd
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 12:48:31 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8HLJKo2325283
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 17:48:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 azqANYbDxDepkivGA7UUDUY1ZZ5unBsJ8WNopvcclrc=; b=DGgNsfjViiInn/El
 27HzluV/9jiJ36bcGAgzst03ZoPvLYo6wMSFJhwQFNDtm7wc6bJY5jvWYSTeisIs
 WGP6mf4p+gPrwxFS+Uu19AsWHsiClmXAgHtYPVl6lX3sqmbrNmKApZw3T0mVFXkX
 gtaGHKri59VyLzReBsC7Aw4WDaSt8iHUL8RQIlKg2a9vBGfg/KDnCWQXmYLAvUj7
 kuSHB/YssIEebCwDY2kaXk24TXvickWcEHYd/DnAAHMZH14PmB6aCtc9UsRVwWQk
 F6OkxQDBCHlDkK3dTIAkO3Opx4YNTuIaDQ7zu8p7oTCYSRk2GBqyNWmvpwEwLjoX
 rCnuxA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fm6xp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 17:48:23 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38751f8cc15so12466082eec.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 09:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796752103; x=1797356903; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=azqANYbDxDepkivGA7UUDUY1ZZ5unBsJ8WNopvcclrc=;
 b=dwC+Jfl1PCE2/vSH7KQ/6Rfeu9p4H0A4GUQfT8pl4GGQvWMpO6DepZYyinGq0qm3vS
 yNzrHHHq07XSkLiXf+7Kg036fCx5ZcY2Vez8M/tzPuI19LivuUgUaQEax3D0NPuijDXQ
 qTJaebofhx0bbGtxQKJcL2vetcv9xFuJA7+AKS6Ui0gTTPKyOCrCPfCbzdhsEE/voHpZ
 040Hi6BFjqQiUr7UgiwFa0igbKd+KxqJlvFSW/SU2MYEYgGXq8MW3Lxj3j/XPzWOygGl
 QT5/Dc+MYKf4WWlBzRuGu3TTxO6wQsIjWwDGw4zJnEvEKgzrwVhjKc/SRCVtrrsvxiM+
 ihRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796752103; x=1797356903;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=azqANYbDxDepkivGA7UUDUY1ZZ5unBsJ8WNopvcclrc=;
 b=tvLt6uARSAwy1fE+XcD4st/i6NQz4OHGAs8FP5rk3OLXIhHJgQRfMI4Tr/1kGltujD
 4AsLmt7iPtvDxElfcN59x2f3o1oart8uQ9viYc5ULUjSzPx4jcKtEbhZbgvCiD7Yf9wx
 bemy+xSCLewvzwALdRXf2PH67kBPn04GQcr2WDw30qhTcuM4MSKCRxWYNu6BasH5LuaN
 yZVMVFiwcjI7uJHlPXZBYGRTdbypxan9R+TYxrEqnVigSBoaH345UqTbv2+4muAM8smB
 qoAQ5BhZJs1yCp9jB2/R0Thhu2m6VcJJmuBupXTberRhqplmoodQyFE9BI26Hk5TR4N1
 RXGg==
X-Forwarded-Encrypted: i=1;
 AL+hErHOCRHdT1y/uXsHPpmxWhaKIQdqbPmZhnzMXidR5HV/E/nbjmqUtxFmEZJwp0qvgqD9GzF6i4FFQ4rJ@nongnu.org
X-Gm-Message-State: AB4q+uHci5fLhpmVIqsIkALrjgQo1fJGz6FcNQhp7mLeTIqIWe2ZcmJY
 7A+OVmPEmzMyHg2w4rbBXfljONDpDAhzjKVQDXJUKa6yloIVDgGz1nPqQTuhvWtRkGzNaSm7+S0
 9ROLALep/RnqLX/nM0PnryC1cKa+4+v8X3twucsYGDWm9ufbNDcv8p/w/Ww==
X-Gm-Gg: AZFdTZcKIEpvgfrlljtuAcBiuXMKYr8zzcmi13Mw97At3orQ/C1wXxelrWWB1S3wvG4
 /PYivCf/9iCmGLC6iOgpEmtgEG3VBmNH4ER/OJ9diAsnbvyon+3OWipwsnAkXThPpXNFTF2yI6+
 hWpYgKgcoHHqz1qjztcM2WPACHBIIrJphcwQv0bhHBwgH5v6ZU3q4dkJtgpztvPliuAGYd7D1V2
 Uke7cUcTgIfumqsMRq/uJfrh7stKg7MQeXLMjZ78Pyn1+TL9OPDnygbBHqhb/jNovC+kehdsXCX
 rspuZdlRzlfjRWfXlaxRVValPHDoeCXcd2ahW1b522bWWrFWcl2LPmVnjuR/kwGcUXZ0xZCNiL3
 NwF7BRkdhSA7PoGNhrhUu9mm8GqH8ZTCNf28SKGv4pvg6YNDGbEqCFofG7V02gUZWIzf9KVza/S
 VwPJSl56DhY3Bg/wdybt6qBF1n21maUP9WoF00cVtCgA==
X-Received: by 2002:a05:693c:88c8:20b0:382:61d0:f375 with SMTP id
 5a478bee46e88-389bc4fc8f0mr203699eec.7.1796752102529; 
 Tue, 08 Dec 2026 09:48:22 -0800 (PST)
X-Received: by 2002:a05:693c:88c8:20b0:382:61d0:f375 with SMTP id
 5a478bee46e88-389bc4fc8f0mr203666eec.7.1796752101783; 
 Tue, 08 Dec 2026 09:48:21 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875221a4a3sm55775944eec.24.2026.12.08.09.48.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 09:48:21 -0800 (PST)
Message-ID: <6b8a1f16-aafe-49ff-b291-b170f9be6261@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 09:48:20 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tests/tcg/plugins: steal key pointer on insert in insn
 plugin
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Alexandre Iooss <erdnaxe@crans.org>
References: <20261208152708.3001091-1-liguangshuo@mail.sdu.edu.cn>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208152708.3001091-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: EYTxaGxhQVgP-wbeVllvq-GKaeCROeI9
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b1842e7 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=hPQ-YMyZT1DceSQ6y2UA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfXzkIHp8ZVh14c
 6Fo/yvP2twxlWbck0BwxLm3XqqovCmyYw7wYRHjhzKfA1N/clK/g5kz09w3t5sQhwRJGYCynflR
 KoiSh66Vyxio64AF8rtdptvHkn4r8aI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX0bMN4JLwSJv6
 D6xoc5HYiveHq8foB8DohV44LQWf7pva9KGsSm1brMVP4F3p4d8NIUcucaA5W5XbdGh5SfHcmFu
 EvSpNuXH4L5C1eh6XUFFnfkQQ2xHDN1iz3ky7499wdboNQjAruy1iis+MTOgqIa31gAjWg8o2+c
 85ZUIxhCY+2JP2qTM2R6IZ/oFOJmzoKA3G5aMzMwtxmd0IT8UTdCCHj4crwDIFH+Az/R8cODzLp
 MvYY6iuZPCjaXfcrmvxoAwmw9gZ1tYm970vu8q7dg8PhqZunEr5VgcLUOp1raxW2TctachEF9oe
 0m3Vr6RDXyy8oS5XjGGOFxEVvPhAcXqZUmfAKRB95hxOfCB6u5lJQVkA32LCnaz6O6BnBEUMNNt
 gSGLp45qF5lUC312yiwbnbPFUfv2nz2jPTXNpEi6m6kzAx9geWHVj657zfij1G46F4PM4KkP9+E
 3xuO63VeHhqkj7Cet6g==
X-Proofpoint-ORIG-GUID: EYTxaGxhQVgP-wbeVllvq-GKaeCROeI9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080063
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

Hi Guangshuo,

On 12/8/2026 7:27 AM, Guangshuo Li wrote:
> In get_insn_record(), 'str_hash' is declared with g_autofree and passed
> directly as the key to g_hash_table_insert(match_insn_records, ...),
> where 'match_insn_records' stores the raw key pointer without copying
> it. When get_insn_record() returns, g_autofree frees 'str_hash', leaving
> a dangling key pointer in 'match_insn_records' for subsequent lookups.
> 
> Use g_steal_pointer(&str_hash) when inserting a new record so the key
> remains valid in 'match_insn_records', while cache hits still free the
> temporary lookup string on scope exit.
> 
> Fixes: ee3878bda105 ("test/plugins: preserve the instruction record over translations")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  tests/tcg/plugins/insn.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/tests/tcg/plugins/insn.c b/tests/tcg/plugins/insn.c
> index 4ab30d6df8..df001bfe73 100644
> --- a/tests/tcg/plugins/insn.c
> +++ b/tests/tcg/plugins/insn.c
> @@ -69,7 +69,8 @@ static Instruction * get_insn_record(const char *disas, uint64_t vaddr, Match *m
>          record->vaddr = vaddr;
>          record->match = m;
>  
> -        g_hash_table_insert(match_insn_records, str_hash, record);
> +        g_hash_table_insert(match_insn_records,
> +                            g_steal_pointer(&str_hash), record);
>  
>          g_string_prepend(ts, "Created record for: ");
>          g_string_append(ts, "\n");

That's a good catch thanks.

Could you also add a matching free for those keys in:
- a new callback registered with qemu_plugin_register_flush_cb
- plugin_exit
so they do not leak?

Thanks,
Pierrick

