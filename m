Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96029606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIwnP+yC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xelHq-0001Hb-Ny; Fri, 18 Dec 2026 22:39:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHj-0001GR-BA
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:39:04 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHh-0002tJ-Qz
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:39:03 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-3282db206d3so6432148eec.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 19:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797651540; x=1798256340; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=WIwnP+yCRnYl+ZxRzFNqkBn7HsH0GcHC5vdFfVzqyyF2iqIyLAga49lsgzKBDGpFCP
 DE6JhKsaaxnEoIwDg+ZbEsK9o0rAvrksnghpwO11QyKL42U8cxKP0jYbdbKyQlTNKy2D
 bzpBMxrIw+hXc54jpqezJPflBzp7vXo4E7TsOxtxCWkC06whQCmJrRWQvbOymwoqRQxA
 O1dbpDXyVo6Po5kl3CSQawsobxfKbO4evoR9bXQoaPtHfNsszoPg1VveA53J9dNrmsFV
 01e4kbxMAruDSg/yziWlaG0E8x/FoYgpUIx1ZHyUfR8bXqTSMu3GxS3m7JdevlJBaHsz
 rqHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797651540; x=1798256340;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=yFTXES6GT8n/x3golv9h/1YKK0KD4pjmcAanzjgQWn+Qb+PpJLTK6SInfH6FvigSXT
 l/3hVeWii4/VkTjT1Vty12/6NWqf2WZZ8JZb3PKDYLTI193GHf8+Jdpm3BiCNgWNXPgK
 bc+Fz2vUHitVUHdio9zXHlxpfMaBf2xT4vECKomN8fvPsXPCJMiKaznVG5Liq9YtiPyu
 qRkCkgUP0R22K1WnvurzSzjgm6EDyfjZ6x3fnokNroMKVUEI2UZHv+p0/Yr6fV2zpjRX
 b4xyJdyDx4q55/m6anCrdHQ8jv33Kdg/rtcePyFqAl1N0DmYr8HYNXoiKy9ev4kCLA4R
 W7FA==
X-Gm-Message-State: AB4q+uG4xGjSu7ZQI5pRubLr1ciSZZXKIp9uMbyKi6WNoCzFcdaCyp/T
 kKTv0+4JqAGi9jhrfXhNT8tYAo0MRp2VL38tbctHXcvmfvCBlcPg+OGICU/mFSj/bNo=
X-Gm-Gg: AZFdTZellvyG17+k+fAftjoXA0GYU30mIKmVY6HccPlF3UiX8PbspRhTgroc0sDqHam
 uRc9ZuaaFGBI5DtsRSKX8iAyChWFenuAOayApC1zRR5YBEh1NJRRAaDiW1rxHFcS6Jd//0cyJ/B
 EUx4iUmfJEYKsOff9SNHr7Bq9wVmOYlkXEbuv/c2zC9VMbvUqygxy7B7FFgBE7qgM53qo5DXEQh
 ndsmpbz55hcdYsgjSYNUP5ExxEQiBAGE6GVUa/Wgd7SBuGrXJkZe2L/c+DnFZ1nP1AlIhkc8vbD
 I4jFF5yRB3QgxdabwwQsX2DP2HMKL7PwtvdM18dlZNc4BIQ94bJj5XHVmC2EzQDbjyVdbdMu7qH
 Sgiir9MmtyvGX7q3LjPDVZQEyeAkkW+gxtHJ96sEo+313iZwZv1aViyPTvb2VP9sPQbO6S2muxz
 CBusPP0tQ4HyNyNITzZ5FEZ51JJLM53SCsUxHsBMjHt3DEw58OMJZaXcknhNzrV1MxtUrEhWNq8
 4rVqoT6Enw8xw4WNbCfpjEQU5uAODc58TgCOSTMKv0od0tQLeXUgnOnjqCrgsSqtezbmbDjs2lx
 zH48sqxyuao9FKnNjt2HvoiTu40XmbdrmoOktarSHH83hxF2rnWFJNvmn28GQ7vBzwgpE0MdPUW
 aHBJp02RITxc3eg==
X-Received: by 2002:a05:7300:e68c:b0:385:ce95:2e14 with SMTP id
 5a478bee46e88-38a9a4c71e8mr951389eec.30.1797651540098; 
 Fri, 18 Dec 2026 19:39:00 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a394418sm1651472eec.27.2026.12.18.19.38.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 19:38:59 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, richard.henderson@linaro.org
Subject: Re: [PATCH RESEND] target/arm: Aggregate PE power states in PSCI
 AFFINITY_INFO above level 0
Date: Sat, 19 Dec 2026 11:38:56 +0800
Message-ID: <20261219033856.3162623-1-q1969730106@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210094811.5124-1-q1969730106@gmail.com>
References: <20261210094811.5124-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=q1969730106@gmail.com; helo=mail-dy1-x132d.google.com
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

