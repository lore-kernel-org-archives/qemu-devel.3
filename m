Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B120606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/lWaDUr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfgJ4-0007Yb-7R; Mon, 21 Dec 2026 11:32:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dovankhai97@gmail.com>)
 id 1xfgIr-0007V4-Qz
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 11:32:03 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dovankhai97@gmail.com>)
 id 1xfgIn-00032N-KP
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 11:32:00 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8e1cd45e26dso3190827b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 08:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797870714; x=1798475514; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rTRqC31dCWrbyE4HmoE3catg8DcsN8usPHjNbFbpMiQ=;
 b=M/lWaDUr2SJcmZd0X7Bks5bSawluzq8BwaCN/KHyih5vt5ydpgJLRCIwGbpLV3+uga
 Vo5J0ONE4tvdWq6zGNXvtpuyqDBkWBLiytpGnGTafq1V2YnovIWKq3xA3SWDaHIO3Bru
 o5MvPh169UFN+j5trN3m0wNtuxz6e4FvTNy9Q9/RSM+lW2VocPCX2HNJvAn//wP2hFev
 hrbij7b8uJmqYzCVEl2XqHhPkjkla3bDMxCK32v/Fskcu/OKuK5dJXnNIzfRyjl5cUSJ
 UPG1JtCMGXLnCouO3c5X9EZqO8m5djk4FL9LU24A3Ea5vSb2lrPzUHUdO9yGZym1iP1M
 qOpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797870714; x=1798475514;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rTRqC31dCWrbyE4HmoE3catg8DcsN8usPHjNbFbpMiQ=;
 b=WIApO42JhMK85Af66ifFwtET+nUZK7g6OkyMuaHv2P3Vt/sfrZYf9JihpRHF+chKu0
 U17BpYyV5nUWuiSJQOdJkW+T4CKkhJGN0TPBRhFuppDweMAXozKfvAiDT3BXHO/8/EQ1
 blc3tJrqJvvmZjtymqC5SrE36fQghMlgbVRGVN6OFX2onhOSeY6qWArorHzs6DAEegu7
 t7ECaWYNVLnCxHAd0aQxtinud+IOSeKTA7ZrelfhJDf/K80DCF3EkB9KYNTXoEpmz9Qv
 6ZGVUY93KTK63lQHOgcFtBzzDPbnAmm49gvfyqhRTv5kf3+1xeiaXsbRAuGrOFQx2cSZ
 Lkjg==
X-Gm-Message-State: AB4q+uGrvd7iU9QuzEfaJRZ3kWaQ4AbSp6n2vLKphilgorjHRHdHbhGi
 EzFxj5P76eC4rTkJBzKo1kY5E+A0G/Jm1G/w6wIH7vrAUe8NBeXmM1do5sv3q/5AfcM=
X-Gm-Gg: AZFdTZeVv628zdAtLKyqz2pzzg8xCh6GRu/nGL4ocEJceB95pGHCkXOIpjRTZEvHj4E
 eLYVYb7EMPJd0HGE/w+yjWlim2kFzuMVhSKX9Dg1gSb2qydtbg9kwYx9DvTKD853cUfhwXe4QP6
 oGPc7tiPObEFakTbKUI1GF+v3Lp8m7oXwCELItB4iiaXCZYFcWN+QZuqCVYtYU23Ynha/hAgLi4
 ooo+TQHx+x6lRgzKQLNHksHZriDAvm4uB0gREcdawCn7QuPuwzoO9hTmH9IrvuqcORSffxyPi9Y
 lTLcX1h327aHAcmoGceLhgJZPr3OQAZxcvDtGwcQpS8D5uJ+OMwLEKByfy5X/8Bt1xrD0AkCaRu
 xN++CYd27GhzqbojeutNVaGTHMiXF3m5Wz27BWmrY5AEXkm6Eg8V3H21eYr9xPxU3X5wC9Yh58l
 abqqIP0Koup5vWdfX+msm59sUhHHNPP3D6UVshTSjd4M+LSGdA5kLmUKt0L8RSibcCSR1SGURjq
 rPEDZ8Bq8gG71mhoWEacKaXCfTQqJ6R0KmLsbnQBkSyIjkP5GPShtOxvruoZzapeY5114HKhKQw
 G7mSgALH0ICM60RL7cHxLmOCH/Q4TsvBSLSZ+YLgKfp7VHrIGScZEzBbwQ7Orf6/YzanvQ==
X-Received: by 2002:a05:6a00:22cc:b0:8c9:4ad:abec with SMTP id
 d2e1a72fcca58-8f246da3384mr5631671b3a.29.1797870713840; 
 Mon, 21 Dec 2026 08:31:53 -0800 (PST)
Received: from ubuntu.tailb4b152.ts.net
 ([2405:4802:3f:6240:39f0:d9a8:7c25:35e2])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626bad5sm6047067b3a.33.2026.12.21.08.31.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:31:53 -0800 (PST)
From: Khai Do <dovankhai97@gmail.com>
To: qemu-devel@nongnu.org
Cc: peter.maydell@linaro.org, pbonzini@redhat.com,
 strahinja.p.jankovic@gmail.com, qemu-arm@nongnu.org,
 Khai Do <dovankhai97@gmail.com>
Subject: Re: [PATCH v2 0/8] hw/arm: Add Allwinner H618 SoC and Orange Pi Zero
 2W machine
Date: Mon, 21 Dec 2026 23:31:34 +0700
Message-ID: <20261221163139.2521315-1-dovankhai97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261109113545.18561-1-dovankhai97@gmail.com>
References: <20261109113545.18561-1-dovankhai97@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=dovankhai97@gmail.com; helo=mail-pf1-x42a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping?

Could someone please take a look at this series when you have a chance?

Patchwork: https://patchwork.ozlabs.org/project/qemu-devel/list/?series=532668

Thanks,
Khai Do

