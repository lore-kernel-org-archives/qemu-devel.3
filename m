Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695E0606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pUQUWSl8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgy4-0003Ho-AU; Wed, 02 Dec 2026 04:49:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xYgy1-0003BI-J4
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:49:38 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xYgxz-00031A-Rl
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:49:37 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so11750721f8f.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796204974; x=1796809774; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dWY+fHAbPUIcEfC7mUhXIfMZcv1a1E7i6NoIUMcF/Js=;
 b=pUQUWSl8Ji9RnW265ATI7pi0IpEJ2QFphSP2RP20q3Y4yqpkTyeBRWiMA2qg68niAS
 9n2v25dn/L2pAhfkd9JkJMOoOYf13Sa7ZU4IKb+A999KFy0dbDTV6T5Qk9569mpdD++F
 iLVFa3WJHe7W0sL0p0vkf+kmLm228h/0HURUfKX+r3CKH2oXJxoWN6+4D1T37e83Z5A4
 jOETR5BST1UYBHENpp4umqGjFqMkqfZhNivnz8GixhmAlBrwuqqFiIyDIYofqntiBrH6
 ESIdSNj+OyiscU4/9hq+vWvRkBp239Mj30sS9+SIauyvu1YoQB8yS5fQ34wvfOOozsDF
 BXrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204974; x=1796809774;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dWY+fHAbPUIcEfC7mUhXIfMZcv1a1E7i6NoIUMcF/Js=;
 b=UwBWu7MKupCDP4la23BzFka3lAbwQTtY7ogNwcFJk0oHZxPMqynWjd5bcfJXHKvX+1
 N99MeXRpiCy+9M82RMrTuy+njOSgDJHzlbCwfeEzvfiWMtyoLTt7z3xHE0Al6OqaTH2L
 GM0KYu15WHI/J99eY7y47hrd3CmzjA14Np+d8RdS14DGKxvdHZ99y7MliBkNcaVr8rEn
 hE+n4+G/8ufmIz7u1e9NKgoLq+BVwZfmrb5TcOaoGMxyDa9qDq+6rnYXEoO9op/lv6YE
 9eQxT0d3cA4hKXnuIfvA+U3tgSJ8tE/S6QA2K3l4cdFx8YQ30vdBrYRBWRqx1TN7Gfm+
 W2rw==
X-Gm-Message-State: APuU4Z+pS2TQnEtJNSPyqVT5AkSRgBv9h5av6N3yNu1IiQ59vTb2M8GW
 78bfnXANkM5wkrADoYd5UVO0UTYLULjV2Oz1Pq0OAUaoTnBk5N1X+1cg54HLXm0iHusUQHSDmUk
 6zBftR4A=
X-Gm-Gg: AZFdTZejZzDwRf57UO3LocFWHOAZxUB3srcpeMifSZaqdKPNAHCwbKqmnSodB12qS31
 3vINk3NjAb2md7H85NlEmnxWlZ5wMwoo38dWP988BkYiyU8n2I6b9M+rmyh1LnTRYkflWouBPk6
 RNwb/ruAKC5ypggr8ZibJqWCxZ3539Ir8h8dWM61ZnDnVIUv4Rxqj1s7kiDGn1g2AKZ/WLwNord
 TTSp0Evi3SDRynequzCBrMyLNO8SQ9T75sjrqWua81GLrkdtLV6++hAMOhmh2GmZqOJpm991QyU
 m+uRDpyqz1vQgOESbw3SXVVTavucEwRFuUWZ3ItrumX6q5cFnPn0NeQwAQQYz/mPtPj+pkLCJm/
 5DyMBD/kyaNIhSpt0Bb+3ZSQORlSFMvGk4JUtfyQuZxt4aIAIVYA2c2xtmORJnFUcKxsf1zS8Yq
 kfZ4kMI+YgJqoqMZgztjNhAqigKpZxALBbcYgt7sN7uNFl5Z3/zyTJvCPcUCQSPb0GO9Q0KbMTY
 O9CITqKAZrNzMKuSrAU6Ju3LjbYTXF1mxF+55UeCMkFb1Jcj+XqdWYP89P+FrKprPwBkX/HFcAK
 Yaf22jpSfp6/O141NZ+6bSnSwNH+hMv1UQO3UYFIR7rmvnzOevN25sVkLM82whAJo3hi64jUi1D
 nBRD12bzqXkmUzACxv2Fi14iT+TFN/plyiNGMNYdM2j0Gn2pw5yYjN6P2BndFxX/0tDiliXeI5k
 Sh1dkxYOAS9dbHjUKY3IMGhX08MYgi8XYEGUhPfAjeZY4iuLNOcvqJeveXbrfgtw==
X-Received: by 2002:a5d:5c05:0:b0:4b7:6ea2:472d with SMTP id
 ffacd0b85a97d-4b76ea247b3mr57298066f8f.7.1796204974062; 
 Wed, 02 Dec 2026 01:49:34 -0800 (PST)
Received: from satan.lan (athedsl-4431069.home.otenet.gr. [79.129.140.205])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf62f7sm75636563f8f.13.2026.12.02.01.49.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:49:33 -0800 (PST)
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Wed, 02 Dec 2026 11:49:25 +0200
Subject: [PATCH] virtio-snd: reject period_bytes == 0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-fix-4998-v1-1-c903b2e6a465@linaro.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbllmha2JpaaFrlJhkZJqaYpZsmWquBFReUJQKlAMbFR0L4ReXJmW
 lJpeA9CvV1gIAOdUncGwAAAA=
X-Change-ID: 20261202-fix-4998-2ab25ed6c9e7
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Jim MacArthur <jim.macarthur@linaro.org>, 
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1272;
 i=manos.pitsidianakis@linaro.org; h=from:subject:message-id;
 bh=X+jFgY71oMfP9LA9HESjFK65aHskf4ehmaySCV7vtdk=;
 b=owEBiQJ2/ZANAwAKAXcpx3B/fgnQAcsmYgBrD+mtM2DY+PddClBnT2BR+Du1RyTs6KD8RznHI
 qF+yNosnVeJAk8EAAEKADkWIQTMXBtORKBW84dwHRB3Kcdwf34J0AUCaw/prRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQdynHcH9+CdDJsw//fzEe0ci0Xx5rebXJvFRCogVGTOw9RVA
 lWoqmDWGrHKWMo7X2NziZE4YMD0dy1UTdIdLUifxezAOE6SI5pMwS5pfVsRuKz4xBn9U0BoP6pF
 gCy3a+j0P1e4eqadEZny3iPxERecCHVCHG4onGKnYu6wZXzbJ5GEH09z8Kql8ZtEq5O8wRoRb0P
 4K8K6HpQPEV17HTcZ125d9TAyaD0NbcQzWc/B34emVIFr30CNAc1f07U33syVXamtKMrXP5dhY9
 wFPuOBdlPHfKliLAiY1q4jdOuA9L0nDVI8RI1nNNzcsAgvPWDqFzbpbU5p1R/eQKSvwulfFSqun
 DKKrL7jYPEL1Ed1z/wTePFfmdEGiVg/JCQOpRhdepqpMaWgc8iPZjZH5EY7o3jfRpMrCEiT2bzi
 lW+rR+SjsmU5ayZi+C4v/Z0L/aRLdfBrmLc6BfmXoRNDKdN6FrSSk0gTongz//3uwb+M85PgfuD
 W1426OYQ8gN3ZDs8UrzDZsovSy/RH4LyARHEjQubE+8+oggzhhl1gYusKbL6JTsQQnUqpDYYTWX
 tEkAKN9CtGtbwxmlyvDUyme8510dsUFl2XmkoUyKp9QSAbV8J9DhPqEBdMU7JKPq0H9ip3ftwOf
 umUmctn0xnwzXuNstN6OUFJZ2VFZO9jONQqIRuO1Tqc9NshwAuwY=
X-Developer-Key: i=manos.pitsidianakis@linaro.org; a=openpgp;
 fpr=7C721DF9DB3CC7182311C0BF68BC211D47B421E1
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes: 9a0f03f81575168283e56dab51bc0f0a13894092 ("virtio-snd: period_bytes divides buffer_bytes")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4998
Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
---
 hw/audio/virtio-snd.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
index 750f9b961e..c39d0299b1 100644
--- a/hw/audio/virtio-snd.c
+++ b/hw/audio/virtio-snd.c
@@ -380,8 +380,9 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s,
         return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
     }
 
-    if (le32_to_cpu(params->buffer_bytes)
-        % le32_to_cpu(params->period_bytes) != 0) {
+    if (params->period_bytes == 0
+        || le32_to_cpu(params->buffer_bytes)
+            % le32_to_cpu(params->period_bytes) != 0) {
         error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divider of "
                      "buffer_bytes, i.e. buffer_bytes %% period_bytes == 0. "
                      "Got buffer_bytes = %"PRIu32", period_bytes = %"PRIu32,

---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261202-fix-4998-2ab25ed6c9e7

Best regards,
--  
Manos Pitsidianakis <manos.pitsidianakis@linaro.org>


