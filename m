Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630E5606A683
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Yz+IeT6E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVd-0001Np-MV; Fri, 18 Dec 2026 11:08:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUr-0000td-Nq
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:54 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUp-0000R9-9d
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:52 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso17300655e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610070; x=1798214870; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g/nfhCg21XI82+UjTOLDnxDjzqvwMFXfV+yNyJoWYtY=;
 b=Yz+IeT6EHArxbeL3yUVOkw8WcedU6XlIDYBovttiQEt0qy7c+qhGJFYIFu1loxlNuu
 tfIb/jxjp9XmDFHdsv0ZGZtup/Z+cIwEtrMBYrVkKxxS/SLA4VUS4badv6c+/Bf4wMPz
 I2htCTiz6Tl7Cdxo8m3JRELBxfxhPPOsLfATNaNNNAeOV/X9P7BKZ0/MYK1KwoPoQ445
 mg28745n8VmCTBVljLMPNVgQ2EPl5aqNhRmMJBOgpqgBUWLPGO4Kh5If/DVF/2mY45lL
 246S81gRbQaYCxCJxkTlfR32kks2faiUgIgFAobR5/7I5IeV9apR6R8SRAtEzW8xuGxp
 +lDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610070; x=1798214870;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g/nfhCg21XI82+UjTOLDnxDjzqvwMFXfV+yNyJoWYtY=;
 b=J+C0Nvboycbsn0+RYF2eNzCQGq3x6os5zzhAtcH9+iUKJDdzlM4YjWD9cXo/1ci3xo
 WN5i36e+hPMopf5fy6ckVscQ5dL5eDiq98SKemnvK0rOe7Mk/l3Cl2IQ3/0dlwyr+4Yg
 NY8+3PjG8Y67WgPUqkxAzKsQ7WfKUvRh7ZBEwzKPFbjxiO/GHLBiDZa1FcrPVaTlRhlD
 FKHY6aS1VtAXoSzJP3Znk9v2VpuA0K1SPdDqKah0nKEpqsPbOTs74mVyt2l0RYYAAQ7g
 ygaKImAiTJSH9thVUjnA2HduSgR7NhBI2/8OSarFcHr2PkKjpYl6TVyRXStLAlW3o2n8
 xmKg==
X-Gm-Message-State: AB4q+uG+hdXaZIQjdKeCV/IssQIskUds19/gKzxVrs+dsTPwOuqBoXz5
 YNgnWLRMc9n9S5Nysyt5ErqmX4E3FauJQnlaWJh46knKaXJ/iNrebv1UjqegoLLQ/gOCZ/eSUJ8
 G70i6uVM=
X-Gm-Gg: AZFdTZdMVW2XB7vkwQDWlpJmp023d0FCweQ/eAY8DmfhrPzjobXqohiMT7eCw3N4rzd
 ULE2aWe4pkB135GPhVM/3H899sjj5PSUsPoxE4LbusM/XRvNsWHAum9UwIKwAgKbvX+Sm8DhUx6
 JiNAdjal18qb8JtqQMzaASKGe42WZum7cqPnt8WizGfmcJld3yAb6Kx5X9gPODOd098rk81/IG9
 B8/HNEeKoYqBGP9zvXw1gdAF+bzKtn5VT7MJV/0H2RZHJIz3iewJGIvV37ZKBaFCXvxBY9ksUaQ
 RQJ5RTQGmbXdLxvT1YC0JYaIutt+veqQJKXMzKQI2af2ghdDPSSMlzwDhTpbmFuQ4oojEeZogcW
 GqpwpCoDDgcerMep8YV0EZHtAjHHKCzdhzqD1neJ4EzeY76Dirf5tCVs3nzqSDlcZUL4E6fAm6p
 ZqvRsEaTiT/difmAmYyOkpKVVFiY1bchanyNyuJxrGKoK4SbFqt0EiRGhMTPBE+zeyGziOlZbIv
 f1nMGG73aJKlBL7fyjgBRFg6bwX+IVN+SACVpTh6WMV0SPrRNA8ueeUB8WQqejhzyitaPSbK5Ft
 zHqs5sSHj/uQJUr2Nn0MJuwLlqJ3+gqiMjMdfUHYanLgGLATXfUhyx4UhGBEi9Ll+aHd7VhXAz+
 bz0w0qmZ8RlHJjbNs73cbcGoWsAbyoyJJCP5hs46kG5SQipkk1+Dy1s4=
X-Received: by 2002:a05:600c:a00f:b0:4bc:3399:c9a6 with SMTP id
 5b1f17b1804b1-4bda5f4f632mr55676705e9.16.1797610069951; 
 Fri, 18 Dec 2026 08:07:49 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.49
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:49 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 13/42] hw/intc: gicv2m: disable KVM integration when not using
 KVM
Date: Fri, 18 Dec 2026 16:07:07 +0000
Message-ID: <20261218160736.656188-14-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x334.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUBJECT_DRUG_GAP_L=1.561 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,SUBJECT_DRUG_GAP_L,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Fix an issue where KVM's irqfd code path used
despite KVM being disabled.

Fixes: 9718e4ae3 ("arm_gicv2m: set kvm_gsi_direct_mapping and kvm_msi_via_irqfd_allowed")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5022
Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-id: 20261130204811.60370-1-mohamed@unpredictable.fr
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv2m.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/hw/intc/arm_gicv2m.c b/hw/intc/arm_gicv2m.c
index b343e17ca53..c05ab7860a0 100644
--- a/hw/intc/arm_gicv2m.c
+++ b/hw/intc/arm_gicv2m.c
@@ -156,8 +156,10 @@ static void gicv2m_realize(DeviceState *dev, Error **errp)
     }
 
     msi_nonbroken = true;
-    kvm_gsi_direct_mapping = true;
-    kvm_msi_via_irqfd_allowed = kvm_irqfds_enabled();
+    if (kvm_enabled()) {
+        kvm_gsi_direct_mapping = true;
+        kvm_msi_via_irqfd_allowed = kvm_irqfds_enabled();
+    }
 }
 
 static void gicv2m_init(Object *obj)
-- 
2.43.0


