Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279B8606A31D
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 13:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/fz+bBv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcNZg-0004d7-73; Sat, 12 Dec 2026 08:55:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlyle10@gmail.com>) id 1xcE0O-0008Rn-CX
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 22:42:40 -0500
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dlyle10@gmail.com>) id 1xcE0N-0005rN-1i
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 22:42:40 -0500
Received: by mail-qt1-x82f.google.com with SMTP id
 d75a77b69052e-55ade1de0b4so17909431cf.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 19:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797046958; x=1797651758; darn=nongnu.org;
 h=content-transfer-encoding:content-type:subject:from:cc:to
 :content-language:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=R3/8NoFH7llUqJ685naEbqXDzU8D6wiYS6O+JtQIIZg=;
 b=G/fz+bBvP1Zwt8HitZ27UO/sHLXTVm0/doSZZHeGFauI4injAXeMMGn44K01j0tSP2
 eZ6Fn2v1oZNAesnIkxaFtnMvfh86HrdJvwhNbhH6OVZS58TxacdsxmoHP21ehx491aCY
 02nJWp9oGoRpEs52DVb7cZhkzXrN7ou/uE3O5eeMCFrbDmS+62glhu5uldwf/6BTeEKs
 8LGIsEQda//MBWpuELTdM7zRTqQKmX4OX2Z2KuPObV55appXrR0dfPKNxPX3V2/Fn0P3
 GI2fbUY0qmf2XKmY+q2zcrVQUrzQdEoEDpanyH2bS4SvOsMB2L322+aMQovB6oZSZqyW
 YeqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797046958; x=1797651758;
 h=content-transfer-encoding:content-type:subject:from:cc:to
 :content-language:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=R3/8NoFH7llUqJ685naEbqXDzU8D6wiYS6O+JtQIIZg=;
 b=ZGpCTPKg8YGQHjjwhpSJm+bbV2KoLVwWO12hWIfsDwSzTb/mGizsylopPFL/gkMBQd
 BSbqOtx6vOc4TkecRejA1fQszZp39amUcIkBEx1/x2VF8tkdcGKnJ243OXIyU4kIjxiY
 hStJF31fsq21AH6aHd/yrVRAKL2fCTMN0HS4C7j31orPONry4yjrz9BYz5fRx/GD+Zfj
 qJ7HqG0d3F6RGW4ulcQWBlArTTCo4F99TJ5rtSFUob2nnhG+5SdpLzMwNUzzq6DRH8Gm
 XLxwnGNm/n7dyeIjdRECBNrk+mEWWEs2eq2j8Zs02QsNGmX1HmN5kvh0vXi1TdejLMFX
 dlLg==
X-Gm-Message-State: APuU4Z9GxUfMkbU1VNOjuBMc6BTfqFLAwk28pDbEUWbd7oCgYVDUgJ+7
 ykzhMBSjJ8VgukOhJxoBAt+eJPoEFFJKH4jHhGv3Cql0wDUFFQ5oA50N
X-Gm-Gg: AZFdTZcR7jlw1f9OIKI33FVrd1juDPGT3Xo4mKxl9x8OmuX/WXwhY9+QbFwyEKP17Fw
 fKM1oLi0Ttn31aLkY5XeBnBUlbxAUHeyYrAYvLfzbuSgq+o4O9oWsk5bpc7bsDfm1O/MQRslulS
 sQ2b7P0BUKgyiBK8NRmxJC91Nl1co6KU5vxH2EX+t1Hw2NcGQArfqYvCCaKNOH6zBdvBiFttJpf
 BCrQAz9da0PEF62Dhqcd2EqUiHp/7zJK8ldf8JMgEvWXAA1pNR8Nd7CQfwGrr/UknHXNEsupF0R
 +nFN5sQGNAAu2gBaqDa+XG/M3EN+bhbFvFGM99G3XUrSffpH0UvDtem+Yv5VBFOEIcgpf/zUob/
 LorV0pNm06xoitWQYN121u+xr52LF6C4fAQU+76bh0zg1cIlE0muM6OgOsVsgUPNhKUnCcPYb4x
 BbTldciJuA9tsim8qZ1QCbOXgj5Eev7UxVlSg3FUsrGpBm7v0tIOxZIcxu9RaLN5D46qiyZB5wB
 KhizGkKxFhdneg48rKTaHnc4KJQ6CbxThez6Zzt5vNIXuMqWCTyeS/KPBtOycfUSeSDrdp2N0S0
 kCTHBp5Np3yVnRA2CqMW4oAI7US2kXK3elPkqPT1+RhYKAWTm/J2giklcOWTfeoOB67d6dw=
X-Received: by 2002:a05:622a:5d0:b0:535:a5fc:3b55 with SMTP id
 d75a77b69052e-55ea9dcd320mr5259251cf.65.1797046957645; 
 Fri, 11 Dec 2026 19:42:37 -0800 (PST)
Received: from [192.168.1.100] (dhcp-143-103-74-90.gobrightspeed.net.
 [143.103.74.90]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e9a563afbsm30149451cf.9.2026.12.11.19.42.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 19:42:37 -0800 (PST)
Message-ID: <6218cd9d-ba65-479d-8272-9548335ac8a5@gmail.com>
Date: Fri, 11 Dec 2026 22:42:36 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: qemu-arm@nongnu.org
Cc: qemu-devel@nongnu.org, peter.maydell@linaro.org, philmd@oss.qualcomm.com
From: Darryl Lyle <dlyle10@gmail.com>
Subject: [RFC] raspi5 (BCM2712) machine model: anyone working on it?what
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=dlyle10@gmail.com; helo=mail-qt1-x82f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 12 Dec 2026 08:55:23 -0500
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

I want to work on adding Raspberry Pi 5 (BCM2712) emulation to QEMU.
I'm getting back into C, so I'm probably going to make a load of
mistakes, but I hope I can contribute something.

Ideally the plan is:

   Phase 1: boot to serial - Cortex-A76 cores, GIC-400, generic timer,
            PL011 UART, mailbox at the BCM2712 addresses
   Phase 2: SD card (SDHCI)
   Phase 3: PCIe, RP1 (Cadence GEM Ethernet), NVMe

I would model this on hw/arm/bcm2838*.c and raspi4b.c.

Is anyone else working on this? I want to contribute.

I'm not AI but I will be using AI. Specifically, with writing e-mails to 
announce what i'm workikng on.


Regards,
Darryl Lyle

