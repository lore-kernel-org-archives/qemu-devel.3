Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7C0606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 04:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GCI7tukQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8RtJKAk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZhCI-0001LS-3E; Fri, 04 Dec 2026 23:16:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunil.laxminarasimha@oss.qualcomm.com>)
 id 1xZhCE-0001L6-NB
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 23:16:26 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunil.laxminarasimha@oss.qualcomm.com>)
 id 1xZhCD-0007d9-4X
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 23:16:26 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B53jbhf214536
 for <qemu-devel@nongnu.org>; Sat, 5 Dec 2026 04:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=fBkPMPcehxPWNBFkXB6c+y+zUoMqO4UBzSM4x7yAvVw=; b=GC
 I7tukQksKX+XHZIl3k9lx7uEitkliOLQPmA1sPTagOBy421QnPKIlvvUHd6UPT6S
 Oxdgd0e5GuiwuDpuibekFsAyNXytP1jh60ugwn2laB8Xj46M+uB5kZnTQk4acIi9
 50JwMiAsnSW45D88Afem+T6AkZSKzY5f34qX29RqJwCjLARENGg9IZmpMiKL+ez3
 UYB0aGOYIbB580SJuEO7Xcy8FbUuPFpDwnJUBkaTkTAj5gMA5CBhIG6QF569c9aX
 AqXCyCkRxIpHvcsPfFO5NqiwrVNTk6qTvCetoDUeZQHxuhd2I8LRSWOACfGHlxlN
 BAAh0fnjd3JItUfYgSVQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcb07g20j-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 04:16:21 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b0e878f574so27192497b3.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 20:16:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796444181; cv=none;
 d=google.com; s=arc-20260327;
 b=NgiIL8G7qHfYHsFQ2utVjjDDAELae0RySb55+ckfbyZEikehgonhEKFCfpQzRj8nnx
 StDHSwl8k+AaGOY/qGkmzfITiLgIssFnayLnGKluH39FJ5ZoV6gniiXtWKnFwFJRRBGD
 T2WUD9DuTcZ8CaPk/zlrrjV897dL3YzaMd2gryM1eR+IpxfRJIg3nxBi8bly5NSR93KM
 50sSzceUG0OMFcpBEM70RqbC+wD7Sk5B4HFBWwiSzKshMM93wIs1kzBY6Sky58dQ/BSn
 q6b7zTIaC2xTC+2NxDaUI50tAvbq3mATATqa5NiHZVnxP9mE51Te0lQT5CRP/uRBKKR5
 Jg2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=fBkPMPcehxPWNBFkXB6c+y+zUoMqO4UBzSM4x7yAvVw=;
 fh=SRAGwX0f07/D2VwcKF9OwD1oPndaxLebGsNYKIMQnuk=;
 b=gulveSwIK5BDNRX5OAr1RKgkTghDtFs1E/LnAtoWMtdaVNJDrPuzTNHBOXZxWLtqZh
 MItqtrU3VdGuxSW93LNw9OK+zLJ6YDyfviriTGpoM60VnqPN9TUkAghUybWI0kTmfhts
 Cx6IJT0ur6nmqlp9HZTRUhbOzeIvovQJVqdc+QIl86FdbvtXO34zyyN0nWzL/JPZk9ub
 pKIk15p/U13qrU5lrzED0UlETVzYU9S8klxPABNGVc+1Dp7d9rI7lqHSR4sajliiQVoJ
 fbbKIMUsHGa5SFi80SFDLPL6/VL4cFPGzJehKbepkV+r/ucn9FMApXnEQzs4R5zUFzcG
 pM+A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796444181; x=1797048981; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=fBkPMPcehxPWNBFkXB6c+y+zUoMqO4UBzSM4x7yAvVw=;
 b=S8RtJKAkeLDSD9wFq0Xn4XeVruM1wkRSl+pJWIn4jZ1rkDCBrxDxyIrpEiRr0r1lv8
 XgGm4QPC/RZI7eXcSfR8JTHXU/7UfDVdsIUVpHajaOWO0nEmN5Ye0en9wV0dgtl3E4yg
 j4GFikXq/W/xEIktyDthOuf8yLxcSVb8gut4ZQTVIamdl4IMEMmpn0V1WNcQp6sgjTrs
 9Cc4vbxYNgMI3HbB6V4yHp6wSilsUv7YgwzIXddF+wJdZ4IyHKr4yQ7TXqQo0smxWaRs
 XHpdUyR2uQTIq+kPllBJuN38/fU+mURCyBRz8ChigKAbADhF+qKdaXGXtTSr+z1CRfD7
 6dHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796444181; x=1797048981;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fBkPMPcehxPWNBFkXB6c+y+zUoMqO4UBzSM4x7yAvVw=;
 b=DYZSmJCTCkSPwOb6N+Qh1zIuFMKT5IO5b+yNlOAkBQ8cVWqULPwxdU83Qq8doKF5bO
 xG5mwduGDpqdLv/uQ/IG6828kd2iq3r5IltsB3ZHvJZ2Ze0hNt9r8TEuZn0RT8e5bhoH
 2CMoLi7sAjf+3stcAr3GxKL7lZHFWgzDXnf+Quj7zOSVA9U0ebEBvMegShrebtzhZ216
 RKz0fc+X2y+zpT2QnnBzdD2xIlM5p5UfHgBpKfIDu6N3HTTsaomBV2H2i+xQXgYy+R3A
 970/P7CUTL5YradvwiW1iN4BRM5GQuPh65R0SpofjSGBx+MO2Wm5AhZNSjhfvzsec+G+
 nSFQ==
X-Gm-Message-State: AB4q+uHXhyt05zobWNruP+gfc48NDy1b4u2i2Q0gGhqF13BW6Hdyx+ts
 wBJz0dHn/WefUW9DOiEIwJAN7z1nV2mNhWltctff2oBAkoe4HaPR5BfoXEJV2DEiTasMoIyng9D
 u3wTn9g7fu05M+Me4nncYugcq5NZkxNwcoQ+E5XCCA8c4JsQcqA9Vk7h9QBvAnLSoIHr1V7Hzwl
 JPljV3RaK2Y92WjH2qWbiSydQaMpnNmQHY
X-Gm-Gg: AZFdTZfSuxhV/PoSuhp9YxeWYhg3nUm21V/exuzBgfNTgyPjNZm49tePYnh9EWrLMGA
 0UrgZn0f42PCugCN9H4TrIXSeD6RFdRxomZWQ/CELphoZupxhT7LZFkdu/ppx7MsuKpDUIopscy
 vu7t7EfXPjN93vVArZ+DAeCEyBLzZ23iMzk/rKTHBxE1QFD//Tb73Q0O0zbTo=
X-Received: by 2002:a05:690e:1c1e:b0:67b:ea3a:1543 with SMTP id
 956f58d0204a3-67ecdf78636mr3695046d50.14.1796444180772; 
 Fri, 04 Dec 2026 20:16:20 -0800 (PST)
X-Received: by 2002:a05:690e:1c1e:b0:67b:ea3a:1543 with SMTP id
 956f58d0204a3-67ecdf78636mr3695031d50.14.1796444180325; Fri, 04 Dec 2026
 20:16:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
 <20261203173358.992632-2-sunilvl@oss.qualcomm.com>
 <9286b052-0ec4-407b-ae79-4c7420fb4730@oss.qualcomm.com>
In-Reply-To: <9286b052-0ec4-407b-ae79-4c7420fb4730@oss.qualcomm.com>
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Sat, 5 Dec 2026 09:46:09 +0530
X-Gm-Features: Aa3M54o0vpHhwwiXYpwvm8-FDqjm09vLu72eqctjiejiweY_3vXG_RjhIaq2pdU
Message-ID: <CAB19ukEDq5k1CiPYo5hxZWUAeD-BT+T_RXtseD3HpwhezCFOQA@mail.gmail.com>
Subject: Re: [PATCH] target/riscv/cpu: Add default cache for generic cpu
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAxNiBTYWx0ZWRfX9YOamuXNLKHk
 oOFJo8ri6NmR7XCn2fDcPZc8DRWrn+2KAIegHSWA8qDqUM70J4htWocNl7tkBBpXmLm0Ka/deb1
 YdLW9efS5rO64nGID9KKSBY0/yoS8tE=
X-Authority-Analysis: v=2.4 cv=R4iWitRX c=1 sm=1 tr=0 ts=6b139015 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8
 a=_-0a2uxetrC54iV71dMA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: 6vdvGllA54mL7fTfB6RQERacmw2Vwkuy
X-Proofpoint-ORIG-GUID: 6vdvGllA54mL7fTfB6RQERacmw2Vwkuy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAxNiBTYWx0ZWRfXyXMhpBlffvCf
 V8SRviIH1ms5S4mkFIKOBMQIBbX5bDdtXzMASuZrOEFu+puTSPJZO9mAuWrI4UGbJXooGSh25rp
 aJMsVAujEpFvri9rI2K6u6HTmCA1hC6mVl27yH5pj58u95pPXFcj20IR0e10+yZEhbePxPoOUPk
 X+UPLTxYz24NUs8ThSiiD7wBcT9iaM2tR5AJCvQAJcWqaoJiA8RpCIB16m0cIKxsrd6uIVA4+X0
 IyA2VZ7XZDXv3aeBgyO7aBI1rUJiMTvyxJ/k8QhJQE3VxCzxI+/JaG+tPLBXAZZe29QrJdV2j7U
 6ZZHuB0U2t+5PP+ep8TFDXzfmwTFjmrN4tEPlzBEC06vmjNxmpnBgOHiSdPGVwrBc0eQFdyWULq
 /KWtCHjxcnWETM9znPVKdf03qNcHCZczuVqDtvMV3Byp2BhTo3UDia5pf6KURwpw0gIwj38MH3p
 tSETzGcS+TS3bGmT8Ig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050016
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=sunil.laxminarasimha@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
Reply-To: sunilvl@oss.qualcomm.com
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 5, 2026 at 1:39=E2=80=AFAM Daniel Henrique Barboza
<daniel.barboza@oss.qualcomm.com> wrote:
>
>
>
> On 12/3/2026 2:33 PM, Sunil V L wrote:
> > Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
>
> Patch LGTM but can you please add more info in the commit msg, in particu=
lar
> what's the intended purpose of adding a default cache?  This cache struct=
ure
> added here is an abstraction intended to facilitate the ACPI PPTT work.  =
We're
> not going to add an actual TCG instruction cache.
>
Sorry, please ignore this patch. It was a test commit that I
accidentally included while sending the actual series -
(https://lists.nongnu.org/archive/html/qemu-riscv/2026-12/msg00169.html)

Thanks,
Sunil

