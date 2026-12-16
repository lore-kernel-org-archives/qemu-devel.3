Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFDD606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=DzfE9hsu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xduPW-0008Ky-08; Wed, 16 Dec 2026 14:11:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPS-0008GL-2Z
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:11:30 -0500
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPP-0004pQ-KJ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:11:29 -0500
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b503e2a87bso28752807b3.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797448286; x=1798053086; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WQErd8cELhzPSYyVsonQyNMm88XxtokMX/nPzisf5nU=;
 b=DzfE9hsuXg8BkibEPlQvQN/q32p4tNTafTO7GL78AZ6qPpVY2YvL4O89CttE9s4BZs
 Mq7kfacsyuR59pJmEDAHOtDW3PBHONA/ft7p3W2VpdHlGzeKoVUQXyb/UxdFXxSlPI9w
 Nzhk2lIBB4BBcqIgU3RVZXeYolb60n+zy+xCbwyDO8cXVzGjyncREb5acCPo16J4LnPi
 vkV2Ty+ga0ZH/LND40BHy/lhpuWpDDCJbab/ENIRGibMAAYAQscbhwaZK+5VRzKANKFO
 uSAl2Iq61uRakI3L0iXu42wyGAJjWTk+68S9TqBcfwjqVhwGpTm3JNYIPjNRulneoSCe
 mlMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797448286; x=1798053086;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WQErd8cELhzPSYyVsonQyNMm88XxtokMX/nPzisf5nU=;
 b=o1aPCBc6Wohns4zEhnswXPasMIEZxNt0aA5SDrWnjcdAbiwKciHv/N3ecek6iP6DD3
 oz1FTni/ZKJM42VNsCvIvRE/C/T2BhKuSr5aqTv9MTOQsNl/83g23qi7PfnCVjnw8yp6
 OLs+yI77CZ6fJperEo/trelH8zmKAe2/aY9KMsIFle8Wwq0JA/4Mo2ExIQNd7Q49DDax
 tWBV82gyHgaw7oYTHx97Inp5kxawMNNHQNtsPPeaxI0z6Iwod8y3o00lZaAcQGWOieZE
 NPXnHdR5m/d5Z6r3mRgrL+VaEcZB0T5nD0hn7vDeFBsXZlArLjrgwtEOmrf7H4kBkE8e
 QFUg==
X-Gm-Message-State: AB4q+uG8IMUUFyspmSk5lEnyEhehRgDa6BbJkkBOwpQqFImRNqiZuwkQ
 ft0HcU22cCGv8RyUeUxwMmIqy4T7VhTD7O9GfHHs6G1hdjpxCE7E2XLIPZCRglFeMJ0=
X-Gm-Gg: AZFdTZebUiUKV4pgGP5ZsFcj86f4sO0fp8vcLqOnCTpP8uve245AMx4DdV+q3feW/P6
 0pOItuZLx4DMDcPKFvKXwK/tzAUvbYYzDh4cx/IRZa51kFA2by5xlEsRgzVF7uTtA6TGIS6k7GP
 aTR/73ZWHhviyTwApUX/x/ESzCCgVjxQW5Pj0qdGCcJOS0vuku01/DranByIUtIYUEU3tJrR24f
 tTNKGJS9AaR6NQYnGxttOLFp/Z2MY3o9owCGaxZ7ohuiNQxF6EbfN/ub9j5vAlwGBSvfKrcmMNJ
 a+CiAbgEKLuLkUULFEqe0jslVioFTAA0uJDBmuZO4R3SB5VJ3g93BweIMoQJxywkHkPg+tQ1GOP
 48HlxRSL6LOjXA1cViX6IG4nqolIHjt0tE+nkwrQ0IYaXyX+ZKVFsjXhrrNAvh3AeQlDKbrMNj8
 3SCCkUXopUANuaa4YCaYeSDTnVX/c46s5RMC+W3/JxfilKqStOlm/oa/UEnFSguDheXUZVV0B2H
 8u/0LzzaV5yoSypmH63pxa1SoRyKa8/TniO1UBLyLGK6kzdKelaEodbSXWIkbCQllQshZrJWuab
 oJkoTCLFBnF8mNtYEM7SsMCr69Kqq9XvfxPP3fL5ceontmyAOl+E3NQnEz1IomwJWtaS2oyvqmw
 ZIQ4enLqzH0w2+JyQH1yT9T79
X-Received: by 2002:a05:690c:6603:b0:8b4:d26a:aa7d with SMTP id
 00721157ae682-8b7bb354be2mr16597697b3.56.1797448286428; 
 Wed, 16 Dec 2026 11:11:26 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8430aaasm28291767b3.9.2026.12.16.11.11.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 11:11:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/4] hw/watchdog/k230_wdt: Fix k230-WDT MMIO size and
 remove unimplemented stubs
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Junze Cao <caojunze424@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
In-Reply-To: <20261213-k230-sysctl-boot-v1-3-403581f08b1f@gmail.com>
References: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
 <20261213-k230-sysctl-boot-v1-3-403581f08b1f@gmail.com>
Date: Wed, 16 Dec 2026 13:11:17 -0600
Message-Id: <179744827750.1512119.1035292458510775303.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1130.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 02:11:34 +0800, Junze Cao <caojunze424@gmail.com> wrote:
> 1. K230_WDT_MMIO_SIZE was 0x100, which does not match the 0x800 size
>    defined in the TRM and k230.c; change it to 0x800.
> 2. Remove the leftover unimplemented devices for wdt0 and wdt1 in
>    k230.c.

I think these 2 should be separate commits.

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

