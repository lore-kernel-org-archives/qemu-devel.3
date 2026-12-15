Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D23606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RTsVTA4J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTLn-00045x-AD; Tue, 15 Dec 2026 09:17:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLb-00042q-I0
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:45 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLZ-0005CC-7S
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:43 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so7819345e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344260; x=1797949060; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XDreeazlHD2gTfrdP46P72hGHFWScXdyDJNJJBHelwU=;
 b=RTsVTA4JLXZlsPP5zFeSe0BMVclW/7glNyw0/fc+rYxtTfVG0V2siFFW7jbeFS+HfD
 rwlkY7y8N8+Di2WpxykpDbjCFtT6YNqHRvWH5ADlndiyRET4dfprpmJojHRFI6lkqI4o
 sz03GApi/bwnkpNwMRCb9v6VPVlI98yKl1yCDRvbI1JA/VrqEOKA9x/edfXTHn/IPKQ/
 +blGjrabwYCU5IYeVtHLJaULW/6UC4SNE/x79xwojKgrMTE8mXPNeUPKWvZdao3xDhVO
 Xp0kkM1njpG5ZMiNE6+l4hsV7Y4h6kRE7JUmBeJP8j7/4yHP60hS+wjPFY4qrG+d1u2H
 fDMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344260; x=1797949060;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XDreeazlHD2gTfrdP46P72hGHFWScXdyDJNJJBHelwU=;
 b=PdBalIBVwCd7trfdZEWqttwaabCFgyc56YEp0Pqbnv1MJjVmXWO2Y3RE7XKlV+n58e
 BC2bJObAwAByxgzx/tPD2a20oWyLCY3w1bval7ISmoq8CCPeRVCvj79eM7vHcUvXiQ0k
 41oIPDF2uZR3nvjremZP8TY68uaJpAUWBL3+nU6DOQFQNsLSpcxRhH/jbHgmb00Jla5n
 lxL35BcJWQgmduM3W1vy3Ol3GgJvLyznnsiLeOL+LTXegj9XmE5DBL8yP5WMxcpxDsps
 etCvK1minOCo8NIDxjkU1XDx5zN2Cwcss5dqMvESTq8NE1sQb8cjDvn+toQy2Tk86fMz
 Nmaw==
X-Gm-Message-State: AB4q+uHIRqEIzwAQLdXcd4K3g/uwqmtDZTa5XNfGeHDr3lWEpFO67y++
 SgQiHI53BrVFscpErLX+BhfvAGruUuYdyasLTH2qnQZZ2G7Flp3wmnPdzUsR9XvYFLz2/bT/nMk
 9QJwlRbI=
X-Gm-Gg: AZFdTZeLNvE50Hnq8dtBgJKn/90RQa8GccffxTeFGawo2nPJnKaA4eC8On7SsduqSg9
 aoMvK2gKDvTEtl55E/aHAvFTBTBRsqDOtKfWdoDMLpfh0oc6pAHXYAsUhZlWsbFMih11+gHrQSq
 amjP08sDXj1GtRHGJndDlaHHwng5JwSOcayxCCmQ89qCQ3PI5gXw9A+ptYOr3s8XG7VDSfMVIGt
 7ZfKIdZ046ZOVQAFN8xDIBfks6dm2RCb24lL6RRMnrntFoy4r3wYS8/Fjy7KGQNl6QgYJwrMJ4a
 qpXRfvdmw1pDgMMH+9IRePjJ2bk60onRMlUJxljM4jIViNVxX7l7pvg4GDPlyirJBpfALIR/gey
 6mmSMGsufvFnvpo34DENwq58LcOgHlievGf36FIsTbtoC5bGjXsstI5zF4CteVlQrAZprpk57RM
 UvSHqkV7PzzXGOeaeFgieu8cjHMxl5y7wRYnPyM4pOaHjiG1Pf3cY8FpYU/IkRrSbF0XstK6ey1
 jSpdf5CplfwgzduNbdUpt+0A372zuMF76aP0oov66AvD73XsjVb7/vHZjiHF9OrjLbzAUWMz474
 vuXXmHCuAYlc8TrpDnHSHFqtsgRjFUH+Zm3FBe6d3Pdl9MmQnHA8MMMfFJ4/gH9HN4hZtu+7bS9
 Sri+Ui/kGBENUnRLcOmr24WkbzCf4knEBwbvywoDn3XDFo2bkXsVRUP1JNP9V0h4RlmekktrN4H
 ca6B1BRbJk+dBiL/HeFT5KHxUxyngHSJ7iirWHNKYZ7nx3aKLtI5Q=
X-Received: by 2002:a05:600c:5395:b0:4bd:8327:c400 with SMTP id
 5b1f17b1804b1-4bd8b919cc2mr51873715e9.9.1797344259923; 
 Tue, 15 Dec 2026 06:17:39 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:39 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 03/10] hw/serial: char: clean up qemu_chr_fe_write test
Date: Tue, 15 Dec 2026 15:17:27 +0100
Message-ID: <20261215141734.52419-4-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x334.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that there's a 0 return code instead of -1 + errno == EGAIN,
check for rc == 0.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 hw/char/serial.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/hw/char/serial.c b/hw/char/serial.c
index fefd2cf9fc..cf0cc53cba 100644
--- a/hw/char/serial.c
+++ b/hw/char/serial.c
@@ -263,9 +263,7 @@ static void serial_xmit(SerialState *s)
         } else {
             int rc = qemu_chr_fe_write(&s->chr, &s->tsr, 1);
 
-            if ((rc == 0 ||
-                 (rc == -1 && errno == EAGAIN)) &&
-                s->tsr_retry < MAX_XMIT_RETRY) {
+            if (rc == 0 && s->tsr_retry < MAX_XMIT_RETRY) {
                 assert(s->watch_tag == 0);
                 s->watch_tag =
                     qemu_chr_fe_add_watch(&s->chr, G_IO_OUT | G_IO_HUP,
-- 
2.54.0 (Apple Git-157)


