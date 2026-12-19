Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EB3606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtXh6awL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xelHu-0001I6-Mz; Fri, 18 Dec 2026 22:39:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHo-0001Gu-7u
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:39:10 -0500
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHm-0003Ix-MU
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:39:07 -0500
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so3271404c88.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 19:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797651544; x=1798256344; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=QtXh6awLvdMTwjOhJhvt0iG+vjQ2zxYmNsyvoTO/pL4j46ZJgrG1rXbfXIcD1Qz/+S
 N+LKdiPbaUrT734FtK4hvh9JWn842x9gV6uQBYw4qFyPsymJ0h9GU9pZAonz92VmnyKR
 +VSh9x4wP9FXANH6k4k+wuBv9oCm5vVO1fYQWppPuk8X4t++sJaz22QdkngrnQZr+cyG
 AcIQUx+HBqVTfOZQ67vii3gKMbU8NZPvgD75p+9QC1zo95rUdsX84CEYV+fKcFnbbvOA
 dwat+7OkKl6IXzZkSQKssD0XBNjgpcHtP/ch3VFIgsNWhpd3m5Sboqt+y+fsWI/f32C5
 Uwrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797651544; x=1798256344;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=QhACBdBCJtFO6DIEgY4oV9BaWwa+6cF5774GKablUbvm1BMvxA/xxalGHBzm++YWkW
 NiC6pdtJSU/IoJdj6wjKAuOzX/fcwN2/sIvYfvgX1zhSHlZLwqWUw+USxnjWJ9HtATeG
 k41le5zSyXYei/tS49JBT0YS0M8oBcLFzch45DkaEbe982QCDEgp4PFQxZOebnLUA/Bl
 sGZRQvMcGoNfbMPcUkreFB0s5OUVk9whASHI/MA0yZm0kh4VcX5NCxTy3cIwwgY8MmJo
 FAz+mCxINbXlSVJpjXYL1tkveFgPv03NJAKvegeS9R/GNMkGAdrn/q9qmJAgodi1FHTO
 Zz3g==
X-Gm-Message-State: AB4q+uHEwngoY19tZ1NAJu6++Nq/pIHw8FwzKp+sLh5VQp+FsbjPWZWR
 WEq/tbdrGDQM46sOornbLF94u+s8ECLEk8OkBcuZaYp0UnEoBlFUA7OYkcGFrdnCVv0=
X-Gm-Gg: AZFdTZfA0sVnyMCm4Qab1uBHPHl6DCChVPhRMAOf+1SluHyOeil4PKAMgKd3/giXZxh
 MDJrPsmqzGKWms8gr+yrucB50rxvKp0jUg0bATLoeQgaliFW9w63RRD9BD/3QayTQ8lB+FgiLAk
 cICG9gRiH1ucQwV2bb71+fcadGR6/VVfCUsyRufankxwG39fZNLzy3gdaAKEmUiDN8gs1zz49Ut
 TxWAMCXUTQ1dalPxOqP7Gyb6TmOikvgc44csdwFiJN8g1TytWpwIxyJ+O0xfDEAgnHl/Jf/SyiT
 hqUgzTp2plPicoD5smcEhPU5KmJOYJ5sWuUkIhF+2WJh0jp7CkxdF5sLHct9FmSmFZz0WIYiXUP
 bHpKxhafL3unf9ap5UvVjU7O9ZvznvawsO3OyLq4+arVjMrcrhOhzYUWSCfi0fx7qoXItuMX5C8
 bXGLcFtgqYRWmdNkR3ei9SjugqYM2IeaQFftlxQEQPkIMXGiMhYlLjujxVdc9pjJmCwKRi9ab+c
 P8+d54CGCu+h9nAcEmna5lCViBFROkuix2mvNiUDR8gl9vLnsCXuGmdtsB69wpkUFcqhDKjtGoy
 ipmdWfpLb1jmeJTRbE7jArHCL8lzP3VBGxoptK2JX2iBlhTtFBP+5TTM5s/nT2txo2I13comfGK
 JKTwYRMSq7raNWg==
X-Received: by 2002:a05:7022:b158:20b0:1b5:e38d:302b with SMTP id
 a92af1059eb24-1c150c80830mr741130c88.27.1797651544118; 
 Fri, 18 Dec 2026 19:39:04 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm2017496c88.8.2026.12.18.19.39.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 19:39:03 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	peter.maydell@linaro.org
Subject: Re: [PATCH RESEND] hw/intc/arm_gic: Bank GICD_ICFGR1 PPI trigger
 configuration per CPU
Date: Sat, 19 Dec 2026 11:39:00 +0800
Message-ID: <20261219033900.3162656-1-q1969730106@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210094825.5125-1-q1969730106@gmail.com>
References: <20261210094825.5125-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1230;
 envelope-from=q1969730106@gmail.com; helo=mail-dl1-x1230.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gentle ping whenever you have a moment to take a look -- no rush with
the holidays coming up, and happy to rebase or adjust if needed.

Thanks,
Wei

