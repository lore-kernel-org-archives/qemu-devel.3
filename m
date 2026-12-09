Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2C6606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 04:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+nEHMDW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb97c-0006Mc-EQ; Tue, 08 Dec 2026 23:17:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xb97a-0006MT-Tt
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 23:17:38 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xb97Z-0000fo-9y
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 23:17:38 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-ce14e15a4b4so206467a12.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 20:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796789855; x=1797394655; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7Vnz/bVleDz8uJjOb+spu37YQH8IbLgKPjGpHQMHGoc=;
 b=Z+nEHMDWbzBUt9T490N6TXFbn2+TFmntrzh+iQ7CkuCY5bJInAzLzlGVeE2LU+SyOH
 kyWQgofckFeUi9XSMJIfpdFKRzvTNBizTrpqmOnawp5mtakc/TqbSjzOdabYslFlYD+5
 xyPCFLNd4pKdkrPvFMfSbPhp6wCnQSDRrXpwSyMY6UT6g3qWrdOUPaTUDuYbIZ1zb7ZM
 bYBxY2523wJbhQFnrdANp8uc0EhBMn0GLvohFbm08mecEGcYcLxigau3JAXCoDne+H5H
 +UUXXp7eFXxFjw+4yJxBJK91MwQWVhzHfBXzh7LCes28vQ8+vowNqIwrR9fzwiK8xW4O
 z8cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796789855; x=1797394655;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7Vnz/bVleDz8uJjOb+spu37YQH8IbLgKPjGpHQMHGoc=;
 b=a6kcPeVhmEHyo0Bcj3uxEetLnIPfRcTQOXSuYLyewmdkUgMlEq9v2O6yvqicLzOUnq
 RjGyMTIEkqOOT+qz567J1snBakaYcIInQuy5oKXjGNgRKxG+Pgh/6yC7Utsv5YyR/MEH
 8hFbxpB0uK+K2S421gb1i8Sp2iJdTeBR0mL12lCyoD4GxV5bbqV11YusVC3ak8i5Cd+S
 aYSL3uYU9IgPq0c2QMifWLUF5Zf5Pqy70nPHettK3xCyeO/hO24E38RWmtohfnK1yyvD
 8oD+t6ovtCsbxrcguCramD0HVc3nUMEbHEUwOkL9UzlX3YyZgT32Pi2E8hT2KvKqzQsI
 SDSA==
X-Forwarded-Encrypted: i=1;
 AL+hErFVmbPIv76ZM8/YlH7qxvOeOMABPdsCDJUYyRkf5AJDxHnoH4kbmh2QoRYmaryxRaprH4cx0xZDKufs@nongnu.org
X-Gm-Message-State: AB4q+uHOsbWnt2V4ayvgUe7cn6FvBhizrbSY13IKGRH9T6i7VtznGqhi
 GIy9edOo3WOhbKPOm+SodtMn0njdmo0RZSdMlOhHvPKtT/mRiKvCvla6
X-Gm-Gg: AZFdTZcPv5JUiQE8gfWiSvUyAkMSW+UcrWSujWovgznLZhyHZmXe5MXwmFXMbq8MEw5
 8/XBWQ7BM8SF4ikJxSDLwM/T4zeTbqG4G45nH3hIfyYfeNJBEu+F/XoqHczoBzVTu1Im/Xxi5KJ
 KVMDr+nD5UF0KVTexWmYVrvUzFcGrnZzlrpJAoVWbnEOV7It2ULjZ6LvL6G1cJb5X7MlRaVJH/M
 HNhWPvHUVIgP3uGdQjMvCAbL4nCLpiHOcGoAwp85lRvkf6J7yqh1puQcOB0rlhL0uAY4V7i8AJG
 NB2b18kR4sCO5Q2gZcPCyRPN2Z+oQstHwxbqyEs+dNuA34ZTIsl8vbKZ5thPBPCboIgTtMR1cVT
 VS+bbCmG5CjPJptzwOXorQ6WvhD+I2xodPrvQG0mETZ+NJukG3cCcd8OS+HkGixyYyJwDkZyUdY
 wNAEFj1QIQiraJy/t3BeOiMtlC9ER/OxpkMjGQbnRtGir5RUdt9E0EXtotlKOTU+lFzjdqvjWcs
 +9yd2aQyIsjiGvWGRFEn2oxpCmaarqqQ2Bpuv35TvT4Leg8p3kau8dwLd/aEXYt1PlOZu/jPZ2s
 GyI4fw7K4WqHiF+uVtPU/RhieXoNRVrsDUdZzjtpdP4X8mrMTLxRpdLZ3PZFGB2JVIk0CQPYqvH
 MXapON439ACzrbqzdj6Fr1KOqyQLxYJ8=
X-Received: by 2002:a17:90a:d88c:b0:3b1:3e7a:6d8e with SMTP id
 98e67ed59e1d1-3b86f370f77mr1868082a91.10.1796789855300; 
 Tue, 08 Dec 2026 20:17:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b884b0c97asm132569a91.3.2026.12.08.20.17.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 20:17:34 -0800 (PST)
From: =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?=
 <aleszlucero@gmail.com>
To: joel@jms.id.au
Cc: alanosong@163.com, alistair.francis@wdc.com,
 asrinivasan@oss.tenstorrent.com, clg@kaod.org, cminyard@mvista.com,
 crauer@google.com, qemu-devel@nongnu.org,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: Re: [PATCH 0/2] hw/i2c/designware: Bus name and FIFO status fixes
Date: Wed,  9 Dec 2026 04:16:07 +0000
Message-ID: <20261209041655.3799226-1-aleszlucero@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209021026.11731-1-joel@jms.id.au>
References: <20261209021026.11731-1-joel@jms.id.au>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x532.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joel,

It cleanly builds for riscv64 and arm :). Verified connecting two tmp105 sensors
simultaneously on different DesignWare I2C buses (i2c-bus.0 and i2c-bus.1)
of tt-atlantis via QMP, and all 40 tests in npcm7xx_smbus-test pass.

Tested-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

