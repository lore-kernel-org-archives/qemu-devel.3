Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 562DB606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xcI/b0E1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZRdS-00014e-Hn; Fri, 04 Dec 2026 06:39:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZRdR-00014U-NA
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:39:29 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZRdQ-0006aJ-6x
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:39:29 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso556011f8f.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 03:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796384366; x=1796989166; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sHu6IJSs4tKPBR606sEQjtf6ZjFEa3jERAI8ncC+tVo=;
 b=xcI/b0E1stQvrnQbIkwGYhAB61iYOHHTHqXLG/EpRYIG1ISpnT27ZT7fFwBwFF1Kkv
 Ws/u46kHceeYcw65tHDwSUm6RxjivhMyDD2qxMOP2eXYM0fC8UMpt1eL8Be814FdHz83
 k93sDilZdu49kCvuj9aY8ryoV4AvBHUvRKDpkictW3zIcJ5TS+UjBWf98wkGc+PfYFZn
 hE5wkT4piLWWI3cLof+OLug/MWkcLRJQ3jznkuuQgfQU2mlxoKiIcdjeKKzdm7WGVFco
 hGkbhXpCJcFEmthvCQCTRzJlGS9UAoK5whD1zMvbTTrrsFVjyyD4QINg0TcNozpq6eqQ
 Igdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796384366; x=1796989166;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sHu6IJSs4tKPBR606sEQjtf6ZjFEa3jERAI8ncC+tVo=;
 b=I+yd+iO5BXnG6u6PhwK8wVjz82Hgu/9q++kt5H4QLFgxiRipMm0MnWO1RfNHkRP154
 FMQXL7ks4q2QCgLlMo19KqDuiGO+cvBeSXD4ImI5u7Z8so2vLTFSA43HghI2KQ0cH8dt
 4IEX/XvQ0lwsui49/TJQv0r+WFNRc6O/vSJAV3PFOrpLWpPk9U4O5qDjFpdtiMwFTkyV
 SzpEiXptM0HLavHCa/D804odQvWuSAmxqAbmCsyMUNv5VFQYkLadUkI8T9XkBE188Sc4
 duhaGm8Na7PMpt7sOUgyXtvdT8u46imULVig/KLi8wZ9ichjnUNEFGN2py5HBVj3TosD
 56aw==
X-Gm-Message-State: APuU4Z+i2mjdw5FQ4dcH8rhpaszat5Jnb3aVfF8m2WUpn0N1rYyv5WY7
 vDeocl1mSeFOBWw0fnoVc12KMhdDVT/AjLLl78FQsFtLc+h8FPjDx6VxFAtQ5GaV7RQtTRH5XVD
 ZU4ZL
X-Gm-Gg: AZFdTZf+4JLhwSsX6qjtARGOgk0b/fpDtPbTXwSR+FkLHehirOyt3T+rsl3Sg8ID8ix
 8ECW7oPkIAWjjWVrJckCHTJAfMFo2Im0uLcKsEnyhDBa3ieowSWQ4Z/lkLN6YXIs47VE2UMFHFN
 xAcm9fq9//ZJfWDT+SQDxfr3ceD7sTXdHCBxO4PWY50CsiE5zAzV3bPtP7alwg8eoXt4/E7xBEc
 BbozWQxWRWQlhEGcejSf4uu4clJSBeiAT38PT9Dl8muahItomBtxVgy99ESydOWuqUKmjuOjNBw
 SMk1Sk/gdxHBuOOnbORyF+lOIWfwvTrN1LNBi11TVFnyvw7GurQIbNgwXxrh6DPzxtrznyKpA/J
 FZ60C6LKPrJp6lz/NQeChPI/3Gx25BPnlQt898bZLLGv1zo5+7OKKa89/9H4wU6d63YXQ+nRBcV
 3X+C6gG/2L+c8vwoVT/5RnYxoN7t8+DBwJvQ+lzMzPiOqLeg9xzcqYcKU6qFEduwNgxeDMwBoSX
 8XeyJhibeHnLN90ChnAyK0ozyS5sSXHLU0FCJMCvX2L08NJHl6g6wOMkv1aGMKNy+ESU0zWnmhx
 AEAqZmIppll5vFm0Z6q0PFXaiTqwzJHBuHhli8fdxjC78l7uzwhDIvNu5ltscLQvFSSnJonfmvQ
 KrQoM+6EjEwsCiYPxvuNVKnUHswCYvMLA/Px+5oyXGFEmDm/Maynpkxc=
X-Received: by 2002:a5d:42c8:0:b0:4b3:e605:1654 with SMTP id
 ffacd0b85a97d-4d1ead4fa73mr2619260f8f.52.1796384366472; 
 Fri, 04 Dec 2026 03:39:26 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b07dsm4748402f8f.30.2026.12.04.03.39.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 03:39:25 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Gonglei (Arei)" <arei.gonglei@huawei.com>,
 zhenwei pi <zhenwei.pi@linux.dev>, "Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 0/2] virtio-crypto: two easy fixes
Date: Fri,  4 Dec 2026 11:39:22 +0000
Message-ID: <20261204113924.2038677-1-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We've decided to mark virtio-crypto as outside the security support
umbrella, but before I realized that I did two fixes for easy issues
that have been in the bug tracking system for several months,
so I figured I might as well send them. These are both "virtio-crypto
doesn't sanity check arguments from the guest and so a bogus value
can make it crash or assert".

thanks
-- PMM

Peter Maydell (2):
  hw/virtio/virtio-crypto: Validate control request queue ID
  backends/cryptodev-lkcf: Return error for close of invalid session

 backends/cryptodev-lkcf.c |  5 ++++-
 hw/virtio/virtio-crypto.c | 16 ++++++++++++++++
 2 files changed, 20 insertions(+), 1 deletion(-)

-- 
2.43.0


