Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CCE606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6R5fD4k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xelHb-0001Dm-7C; Fri, 18 Dec 2026 22:38:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xelHX-0001D0-W2
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:38:52 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xelHW-0000tm-5H
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:38:51 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-33fb4680717so4359859eec.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 19:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797651528; x=1798256328; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jLY6CdcoshvkZQfel4jwDGghEkKtJj3PfOtaltqzBKc=;
 b=L6R5fD4kfCw4nZjRLiE/AtGafu41vOECF8zi3JwQvis78R2FvUQPrte5y+eanqnvhk
 16F/tNOlY3Nh0mr3rfTt8MBtKrce+AdqYUIhtKnodlGbWTkZndsap7gnwkanxzwmXbYw
 mAfAel504/wraQ6dS/AyIqiIQy7hqI9jv0x6p6ZXrnLo7uM94hf0VPsI6co0C+P0hMsy
 cseidkRCdhOxLHkL4Fp1O+IcLkC21IcSjkrrdd7ezpzZLcmmiHayG/t4GAwzMHSXi2Ej
 TLwyW73J/GPKRcpo1Hojd9TxdV+pcXPC0omHFYuOR8QkXmA0qFXkJ59iW3uOftspa2+p
 C93w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797651528; x=1798256328;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jLY6CdcoshvkZQfel4jwDGghEkKtJj3PfOtaltqzBKc=;
 b=LaiRRL3YmQ0IUQ4fAoJ+qFUomdhBv43K/gJg7ZnM2lLgPjb+g0QFK8THuzvMs7cLnx
 eO5Aak3GS2FWjsdoy/WsnhZnIlf1apmMSWfadGGmltZDqixBhWBkoxl6YbXW0pGQqqvl
 fodYZ9Zh5UkveSJaMT4/CY8XiP52PVTsMJzsw9hVVCm9JGn3DUKI5vl1hJIgezOqPaxM
 QAJKuTdWVPyQjwWFbkS8po3nlAyjqC7wa06X/7SB9h8dUrRUzXdJ0wXWtlkQAu/mybv1
 4T5cd1y702jdfHnHVzkpGsKzKpzFDgeWuOAjZxMCOTaSKozmYC/aah1GnnSKvj7bRoNj
 wcwg==
X-Gm-Message-State: AB4q+uGuFz4kAL6qNLufjS/95Rqe95pzc+ovq3Pd3DQ/nChB+imSOwI2
 keg0LwA7E1dn9ikPUUcArz3b2F6gImFjlC91yRNWUB8ycacTFYxkZKFL6Gqzw9NBATI=
X-Gm-Gg: AZFdTZdyibvlPdS6BoN23exF2eeWhdyk5syB/xM4BoeNIFH9sU1UgkMliCpCyjB+xNJ
 gH7qs977liRNFUB/8kJ4nMuKKI1wjMfpOrt7uzEcPkTs07BTplKQV4PSuj6StRqJwKqyfraJrcI
 sfYfNfQR2Ar2yb34xUqvtJQX10ly1idv7kzZuOetpAsYgOq8OOEwMbQkG383XqoT0/vSEmmzfae
 3C4p3YpkOo5e249NAqyxQmn3CpBGHHc3CoDORyvvCHxEAjw6qADHVyRyfvNKPf2zVvmgwOAO51z
 pk5KiLHTdhbn08hOBe1h8L3Ue3PPYbPh1nV0q7ikf2o27Jvzpvfx+683rYOF1FNTM7iEM3sOeOm
 xGsbsBbu1fW4zqY+/YjAzet6SIoJ3QimS+uQOutI40f7cDDa3N/DRC8hpJhyRDyU0bPC3jYG7IC
 AJvgq1hRRP4m4ABGp34/Ll/+Qcv5tuKIkl7QKVRc5GFx1sVLoWPQC4/S0ZX7xD09BrtZvJicKQV
 Y0J6s51sN1HQw+ulBdwZcanM94RttgWY2Pr2prm1pA3FRY9VSS8fTpMWQhufb8qxmyIbMRXsIk/
 cLGuOSVpl7pehz7lpZ7+ykqk9qzkRLY6bN/IIwUROAqATQWsVQR8H0qM/871elP0T5uwV4xUt3Y
 /M8FW928=
X-Received: by 2002:a05:7301:1e8f:b0:387:4867:8052 with SMTP id
 5a478bee46e88-38a99ce1df1mr938078eec.0.1797651527444; 
 Fri, 18 Dec 2026 19:38:47 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a394451sm1743124eec.26.2026.12.18.19.38.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 19:38:47 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, richard.henderson@linaro.org
Subject: Re: [PATCH] target/arm: ignore issuer TBI on broadcast VA-based TLBI
Date: Sat, 19 Dec 2026 11:38:43 +0800
Message-ID: <20261219033843.3162575-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111037.3402046-1-boxzxd@gmail.com>
References: <20261203111037.3402046-1-boxzxd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x132d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

Friendly ping for whenever you have a moment to take a look -- no rush
with the holidays coming up, and happy to rebase or rework if needed.

Thanks,
Xudong

