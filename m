Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB316606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pC1m5s2o
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd71X-0002bz-Mh; Mon, 14 Dec 2026 09:27:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adityasinghv05@gmail.com>)
 id 1xd496-0001k7-4p
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:23:15 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adityasinghv05@gmail.com>)
 id 1xd494-0008Vh-EC
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:23:07 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-ce1a8387e58so1166940a12.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797247383; x=1797852183; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Cn6XXUem34hwqlqSbooYrTg8cRvT/KtMk+yNV1ohmQk=;
 b=pC1m5s2oghaCHVbwt6ELa4GZJlnl1W6u9M29hmA6BCX7OYdGubJcLaBwDDdtB42cn5
 b/9szYgx8d/l/anGi4KEPOEb/nFKQ1LNS8jq6X6WDd0lVHhJUN780B/f5m1vV5fDdH9J
 82J3MwxK74QMTr8L4auoG+vtYx/CXNtiloetXSkAquabuLSC63yA44OK6YzzWmKZ60nV
 2w79yC/CdXE1YS26FCvTxpgs3+4fpzSX97CTnXxHM+4MJdPztDorSciPd9Mge/zUwjpQ
 WKzDvFkVULlQOTG4UK52r+RdbM0rpxvKru1v5eLiUHEka0fhkTGD83OSwXXgaNaVbxNf
 clRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797247383; x=1797852183;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Cn6XXUem34hwqlqSbooYrTg8cRvT/KtMk+yNV1ohmQk=;
 b=iLwBbZpUTsndhkhHDfl2vYwbVGI1YBNBSYCokRrhj06zI34/ZaA7DGci1Geju+MPNP
 llsYntsofN9rihGTlD/c8lb3NHMEZiTCucsAz5AifBI/f8LWQ0nxg+kVhuiB1eqny7aA
 IVqYXQIPX9e5YXejocmV0y5eBdV7fODak1gPCWOI10KiM634JOkw+BNbc64yZ0FsaPAQ
 AaRChA4e/VP+WHW56ASXazsu0Tg5vl4rZh4uupaeehvAml76elnHPhz0HEFw6/5UtZm4
 ojDvQJ1vNPdPrmAlEOZpoAeII/4H6SWnHV6iUVsQx9AyrxXkIkczhxdfJkcKjJPzMAMp
 /+vA==
X-Gm-Message-State: AB4q+uHHk3JKOeSvNhf2oxzsVluNml87KSQL5wIh2uTNaPjnhIQEWFT3
 7dURybAEChi75yDTQevfwnpfvlqxGKqM+DCOVQACnlISUH1pQUd4HTQtvT2ZhM4d
X-Gm-Gg: AZFdTZdBQFb4Xn8hYWMe3wFVVu7BkCjNNCr9nrsJcwq+0ggS2ALRiPua78TQTv+NMyT
 po4OC3r7iZoq0tlfoKNz8yMRfgP5mmMzp+2RSE++J2PHFBlI3o3gP54cRpZyBQUF/lMrAGk+pEV
 n47s2H65bbZfn0OC8GVsKR2FgZnKZqQ91awMDcP3izvzqoEVM9mJUUBEf4zsztlaDR59NRLAHmS
 WPXfABLIibgS1gYJIbcnqZuMrM4MfmK+Zj//OvVo1ksS1lzi5NcAgj7qahG5eKyjyeXYHEnfY4g
 vksOodxwv7UFzM3fqdJRMBCI/Xm2DLYcvplK3rZOKHr12COisWwWyd8kbROaAIL5MzL7OyPPF3k
 EkV/nlnW2sDQ7NDd2fm8KkZPOBKjJaPkvyXcYz8dtN5YENlPD1GNrzqQAYzuJotM9OzMfx+cSBz
 nhxw5Qdn02ZxuN1NXf20pOW3ow9F48P4S6Qc2EZhyX+kd0+Zp3SHuRiIuxCd42eZ79zRgyVX9/l
 Z0EbLkhT0wgvtpVKOUogvohtYvhTNDSC0bMjhKIpiwPDh99nXkhYuGuZuY5WAonCy4VJLwMBXAA
 p7xrV6+1CnWO/1sbYj9RQoGGaMWCyd0u
X-Received: by 2002:a17:90b:5867:b0:3b0:9162:948e with SMTP id
 98e67ed59e1d1-3b8e062af16mr5100539a91.27.1797247383183; 
 Mon, 14 Dec 2026 03:23:03 -0800 (PST)
Received: from archlinux ([202.131.133.60]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bededf1fsm17215958a91.1.2026.12.14.03.23.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:23:02 -0800 (PST)
From: Aditya Singh <adityasinghv05@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, berrange@redhat.com, arei.gonglei@huawei.com,
 zhenwei.pi@linux.dev, th.huth+qemu@posteo.eu,
 Aditya Singh <adityasinghv05@gmail.com>
Subject: [PATCH 0/2] crypto: reject IV on ECB sessions to fix GnuTLS NULL deref
Date: Mon, 14 Dec 2026 16:52:46 +0530
Message-ID: <cover.1797244173.git.adityasinghv05@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=adityasinghv05@gmail.com; helo=mail-pg1-x52e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 14 Dec 2026 09:27:31 -0500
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes a crash reported in
https://gitlab.com/qemu-project/qemu/-/work_items/5156, where a guest
can crash QEMU with SIGSEGV on GnuTLS builds by sending a virtio-crypto
AES-ECB or 3DES-ECB request with an IV, because ECB ciphers have a
NULL handle in the GnuTLS backend. As requested by Thomas Huth, I'm
sending it to qemu-devel with qemu-stable Cc'd.

Patch 1 checks for a NULL handle in the GnuTLS setiv function
(crypto/cipher-gnutls.c.inc) and returns an error instead of passing
NULL to GnuTLS, which protects every user of that crypto backend in
QEMU, not just virtio-crypto. Patch 2 rejects ECB requests with an IV
in backends/cryptodev-builtin.c before calling setiv, so the behaviour
is the same across GnuTLS, nettle and gcrypt builds.

One behaviour change to note: on gcrypt builds, an ECB request with an
IV used to have the IV silently ignored and succeed; after patch 2 it
fails with an error.

Tested on current master with GnuTLS: unpatched QEMU crashes with
SIGSEGV on AES-128-ECB and 3DES-ECB with an IV, while patched QEMU
returns VIRTIO_CRYPTO_ERR, keeps running, and handles the next normal
request correctly. A 20,000-request fuzzing run caused no crashes, and
checkpatch reports 0 errors and 0 warnings.

Thanks

Aditya Singh (2):
  crypto: reject setiv when GnuTLS cipher handle is NULL
  cryptodev-builtin: reject non-zero IV length for ECB ciphers

 backends/cryptodev-builtin.c | 4 ++++
 crypto/cipher-gnutls.c.inc   | 6 ++++++
 2 files changed, 10 insertions(+)

-- 
2.56.1


