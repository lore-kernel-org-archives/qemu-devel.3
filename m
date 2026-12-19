Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415E8606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYKNi0rJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xelHg-0001FJ-T4; Fri, 18 Dec 2026 22:39:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHf-0001EN-C0
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:38:59 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xelHd-0002Hc-Qj
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:38:59 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-387609bc451so982958eec.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 19:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797651536; x=1798256336; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=UYKNi0rJmZ1XlPUgfl3IhIz/CX4zaGbuKqDA3smcRirBhCakYX0Pb5gyLV6iWEaAbf
 Pzgt9tHtvGacW1zP4YMTsZDfP3X5/kU/w1nv3jlS9NMI4J8QE8i1sp3nDwV8A34wClRg
 I53ciLZZuuW0gqeghEEqHx/lkjfG/1n3ZOAYz5rY//gN3oj+00jiPlVq7f/oD/sBCMVe
 1UD5LZW/oYFzIUAAGxWlOYKYbmgWNLe9+WdOP3Cg6Nl9/PdE4xOycm2puR+h6k026TMI
 zYuqkSwHEo0Xrym6L4bFOxgRhafk3tSaL4EP+Lv/gpGEveiFbgoEmv8Iu6zT8M8LGhOv
 97gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797651536; x=1798256336;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rzeobIKBUbxZ8HANnwkm8CbW7LbIDD96rOfHA/mNDTA=;
 b=VjITrbpPbzmx96ABHzo/lxvwvJGt2qnIOlG/0xgXq8zKiNqwSnG4iGLbgokpravTsp
 2+GRO1gufACcKdNXNkCzfwJjGdtpdqhYSoAjCNqqQJA8uEsAuTAhuBgnlHe0YkcsyYMJ
 StNohF/KPLb1E74mbap+uKqUQfXPR1xGqAW4a0OirBn68j7fq78Wn5UB8T0i6i4K1cR5
 i7/z861rKOZWob3xaMzmJ8EmVbNIK9ZB5k7SgxuhK+adSJXpw7cMdx8R2lv4VSve7CrZ
 /qYt8GoiNsoEnrA0Q2/PD7W9hPD9CUEasHCg9LmAvBjBlx8nXtsCRiIBoazLD+ADrq40
 0NXg==
X-Gm-Message-State: AB4q+uG4yb/cudjaoynSpKG2sHXkkixt+wrY0OD8kQHfVc8ih8BCZjOM
 QVD8jDwOGX5aaou7iGnvLH6PF1537lipeXCZBOQg32TDCSKW0NjDh5KCYxz8abMFr6g=
X-Gm-Gg: AZFdTZedpXDS3vF8TgME1kQRVKiDuH0dYq+/pmJoVYvipoucsGKYT41OJgqqKqYaP1I
 eFeAD8uVhEZMQNrKhj+iGUgjCK2Z8r82H33WYnZDum7KKRX3i1eNpMzFC7aIB5qoPDrLJ4hv+5K
 Uj39gZhUAyLSTQbEQYlN2v2cqK359gPGKbUUJE4jPtKag4VDiMBOfS8PVg+El8m9ia0+DmW/7pU
 myAnpIdjYIFaWe7VbFRxxXPz0myKqsw7iV4QyXQKy7y5r8cI/RvA9Z+RBZjtPMbtI2LArBDzfjw
 7+lP+3dIfJ0yeaIQuyaS+dzSlHaaRS6TrQCRn3JYSe6zkH/TZ9Zy1hGZrGDYy+8/RXrsY0OmYhD
 vONt3CPUVY62o6yuYs0xhsYPx3kjIwAfSM8bjfrhJaxLi/ftVbb6d1U5AxK4kf3HnXieZ7mnrXr
 dxzcg4AjY4iLnLQbIca2b3s20pAkU0YVHL152EROQVja4R1RKMPtgjPf4Dq8ykPtRhBrk4rTHD3
 wiTqKabBattXfWdaS/CYXVc7o8/RIdPPjEj67TiZO3Of2rGn2Ee7lVCxtmbmlAc4h+GKtX68oxj
 9S8x1CHIvsxso1gmsA/isyYEmYG2+RdhosIYgg/BwcjJPEIcePb+/xN2znHZ3a4OF6BL1T7cKji
 ZpEQThTLW7/q8/Q==
X-Received: by 2002:a05:7300:2215:b0:38a:71e2:8bed with SMTP id
 5a478bee46e88-38a9a0dc38cmr1056370eec.9.1797651536064; 
 Fri, 18 Dec 2026 19:38:56 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a394418sm1651036eec.27.2026.12.18.19.38.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 19:38:55 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, richard.henderson@linaro.org
Subject: Re: [PATCH RESEND] target/arm: Cancel PMU timer and deassert
 pmu_interrupt on CPU reset
Date: Sat, 19 Dec 2026 11:38:52 +0800
Message-ID: <20261219033852.3162606-1-q1969730106@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210094728.5123-1-q1969730106@gmail.com>
References: <20261210094728.5123-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=q1969730106@gmail.com; helo=mail-dy1-x132b.google.com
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

