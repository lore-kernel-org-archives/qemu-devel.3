Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0179F606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pAGO4IrV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZMpM-0001N8-Uc; Fri, 04 Dec 2026 01:31:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZMpL-0001Mt-Hr
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 01:31:27 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZMpJ-00036k-Ui
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 01:31:27 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso275229b3a.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 22:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796365884; x=1796970684; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HFpZ29w32vAkxJDOPTKke0oQHwTFDrPUkj4w4GNzLYM=;
 b=pAGO4IrV4+v6fjhBfizQpl6YGEnGOPnuQzzJlczbPB7z3VmSKm+9UpukIb3FuhMEjy
 4rGPFoRGJh3394c/YjxVGB+M+qROSrj76T8KqW6ThW8cF9QpLm+aJaBOfbwlVY68JxWB
 RCj9jw6wfZbJPnmdde2av1/I6dBYtow+ipkkA1iXMcjfYKx9uSmWomy1+Vpx63vl7N6S
 9pCcVq6QbnP82YVlO9wzQobR4H7M7K/K8V+Y3w0F1cAvtj3AFOc8MW8RmtyZZlUE+zjm
 bA6I9bHNjbtcn9hK/HRWJz6e3hSF86sSFiQKbpUjWSTsFbRPV6ViKmq6itkBm+frJb3S
 OmZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796365884; x=1796970684;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HFpZ29w32vAkxJDOPTKke0oQHwTFDrPUkj4w4GNzLYM=;
 b=2rSpyUtxH8kLsHRQBHKA1cP3wZ7cRpbI1EKyOHOJe5UqEse5BEjJQZI5Fe616hwLMO
 ezkgsF+cgAThwp3+iPAbScdYQNVwIswT/PqAA0I6CVkQbP3sCrD0yjKpVu1gZLUUCpPj
 VIF8ketGZx4xx52GjMiotMG+l9pMkCjROGLLjglD89FdSXehTzL9RlKP2Qpoct7Z/riS
 Jyyj5W6kgBXdg3Yjj+58PPwVs7mxCgzViNVX3wORYnsRYgcOtr6x2fd32i0GPipPyqvq
 IRCvzHG6C+KV0hM+2FuKVXYJDJ2yjFw1YmgI0CrrmI6ocR95Fo38kGc/S74xQW2eX/9a
 aiqA==
X-Forwarded-Encrypted: i=1;
 AL+hErHxS37zmIKEL8PoBH/7Woi4yX8bsPu6gxItccXbfUvL5Sdc+LSLauB+7emldcDjaNy84mXtAb6vGAY9@nongnu.org
X-Gm-Message-State: APuU4Z/Sb5zJwxmhbeNRsAyUMQkrFervcLTa+8DzmgJnF34Mj1hXs8Ie
 vdhPnwxN2vAJ4XNuxU3L1BVXdft+K9lgQ6g3LqwspbfQjrpeQjdFcqLZ
X-Gm-Gg: AZFdTZc2JMijk+/s0cANOtfRVCxoW152ySZ9s/evYJnNzvWYqccD/dD8MoBx2FpGNVL
 ixoemA3mnLdkZ0EKqf7XX8DkHWRUIJ5qlutzMtTzCGNyDZVBu50CuN1ozaoY2vYW4VlCkI+Tnmn
 Upx6Rhm/QuCpaICKdh7C9UT441SElo+AICj00xZVRerll5o0Cek0y7yF3sF3QQs5QmEGzEY24NW
 5qZCeJQbFlImHd8Rv7Xww3a7j/m4gxrh+L0TrRzS+GflE1FWlSsh2MgJfrPnPIHBo6cguq5hb0f
 DBmWyMPmmTqMuSnSbo6BnP4zwSCnzUKu1LzdqY5uBDzeWT98Fmm1ohmlB5wz26npNsj8fLx0tRk
 m6lBg3ihP69eNveefOdwuEU+1bfgwvya2cucSPtGhdL+sRVCVWpbonW4t9ToGdYcraNYNVSkyQq
 9fIWdp6CPKk6Lz34ZnG7vjqvGNZg0CbAWQzKlWkxstNI4Dalsc8m4sdwfg9mbKn9N2pSgWJ5UhK
 xb0bysNZFA5QbfBgLByxYOPulHYzjHxERVLqhr6i9mdDkCwPYRvksTTAyXaE51a0vLj7pWO9Ze0
 dvLRZrkGekn9NUyIRoFwtNwCAWSt8jmVVs/gOBsOI15yxUOL5lCvotF0WMGtpKCEGGTY6jcHQ1c
 ZONes0om8A+JuH/agbtGQUIawBjKb4VI=
X-Received: by 2002:a17:90b:3c04:b0:3b0:9fbf:894c with SMTP id
 98e67ed59e1d1-3b5e05d62d1mr919238a91.17.1796365884263; 
 Thu, 03 Dec 2026 22:31:24 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc732b1sm2217741a91.16.2026.12.03.22.31.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 22:31:23 -0800 (PST)
From: =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?=
 <aleszlucero@gmail.com>
To: BALATON Zoltan <balaton@eik.bme.hu>
Cc: =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?=
 <aleszlucero@gmail.com>, qemu-devel@nongnu.org,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Herv=C3=A9=20Poussineau?= <hpoussin@reactos.org>,
 Aleksandar Rikalo <arikalo@gmail.com>,
 Jean-Christophe Dubois <jcd@tribudubois.net>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Dmitry Fleytman <dmitry.fleytman@gmail.com>,
 Alistair Francis <alistair@alistair23.me>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>
Subject: Re: [PATCH 00/15] hw/display: Convert display devices to Resettable
 interface
Date: Fri,  4 Dec 2026 06:31:11 +0000
Message-ID: <20261204063119.2172363-1-aleszlucero@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <3bbd869e-fd82-5b44-a210-0e58f23ed81e@eik.bme.hu>
References: <20261202203759.2226387-1-aleszlucero@gmail.com>
 <20261203171446.2853781-1-aleszlucero@gmail.com>
 <3bbd869e-fd82-5b44-a210-0e58f23ed81e@eik.bme.hu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x432.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zoltan,

Apologies for the timing :(. I didn't see this reply in my inbox until after I had already sent out the remaining hw/misc/ series (Gmail seems to be dropping or delaying some list replies on my threads, so I only caught it while checking lore).

I'll hold off on sending any further conversions for the remaining 12 files in hw/ until Peter, Philippe, or other maintainers weigh in on the approach.

Thanks,
Oscar

