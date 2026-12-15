Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE44606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=HVid46fR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYNK-0006H0-Ox; Tue, 15 Dec 2026 14:39:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNE-0006An-Fa
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:44 -0500
Received: from mail-oi1-x22a.google.com ([2607:f8b0:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNB-0007pi-Lo
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:44 -0500
Received: by mail-oi1-x22a.google.com with SMTP id
 5614622812f47-57f16997391so638539b6e.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363580; x=1797968380; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XlJJU34co6izrl/WcwU/zG3MMZHLMMimy8nlXMIIv/0=;
 b=HVid46fR81ZhhIbEQh6SVX9fGFiS/lqQNhhmA3VpqRGH0mJ2FXgf56KSFJRLa7/OgQ
 9ChyDuO6mNmkgNLxV1aA/Geqhz2Qr8lp+av5qFdlmsn2Cyu0iXXgEmK9rjT4w2eJzLRj
 5gNSBN0pY1yk/gTPKHrKCWZGv5ovKeMpvFCj6veCdJ9AuC/GRXN9TFodNOS1xXTKzbSW
 E3y2+nQM/0iFvV2XIAsRq9sRDXoe1CQR2VArbLTbzp1TU9dRAkgxuPLCAzlsPRAXxeVx
 Iuf/XhWBJhZTJfXHZGZEqPVM6Sj38jROBIDlp9w+EaZ4KtnK8E0mrK9aw3I3yrRuN+C+
 GhUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363580; x=1797968380;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XlJJU34co6izrl/WcwU/zG3MMZHLMMimy8nlXMIIv/0=;
 b=pupwZNCkNcejFYQWV4y1gt9y+2FCDNlaGOQAxmMOWtAMC87pR+PKIIsIHhkecs/vS+
 F9r6+XhOINUDAiYC4XgIGnL81Nosa68FNNnjJsFWT0eYM54UAKLXDN41IZBCB54gVmcr
 DvWKGH+r6og3D+UDUyjN0/KZWjH5mLhQOCZTYAxMo9LT+QsLdL8eUcGo/VGH0wrUSfeZ
 l30IErrQaS8aOaNTQO4i22YJn2rb7Bg0xRlfYvxTXQtN+5sXcYa3IQxx6N1OmXpcl6dM
 /bIGMK0Vnlz04IX3GnXdMq0btHBPA55RrRqTKZGLYwV0y+huLSIV107Zwva6CjVzM3Qx
 R27Q==
X-Gm-Message-State: AB4q+uHR4Km+NbLxLY+RQkPO0ry5H2vrTLIAlYqd6vh6BbDclqcmM5S7
 mT3pjmSt9ZzJ0qJ6e5PxJm5cpBaHA4lIqVCLL6aq9aFkskWfUS1tSSZTYMIaJxqU6CY=
X-Gm-Gg: AZFdTZd8/XkbMSbgE4v1yAE6yy2QCsYTj585N9wxMwPFbycZQidHWe2F8tszL1KDRi3
 6QoTtYl8aW1G2q8SphG1iJtK7WOZ86FudxU/3IkdjrixyDuZofNHW9iUwP1giJmXZ5YpXcjKUfq
 B2R7Q5Xe7w6SWyLe+2Mkl9rVcEF4wTQq8PIVNSBtA58mGeLnOFQ5cq5noVrVVdSBGjnGV+GMVj9
 vq4F6uhz9KgJwEiRVJRfhWMVX4DoU02MHvIozTPw87nV2saHhnYAC3ZPLvt6wD55matuxhlU/6o
 IjdUmxGoel+VGfpJmgMV+4S7/zqrtzo5WCVS6z/ER99lLpz2r+0clqEatlFrRFdA08tZVYZYu8k
 fPnVk2SVn2PAxOsUOSQPTgfrhDNyUkR7QSUwxchFxbKaRkbB4dXs52fVmOfWSOFwnpBsFY1zd9u
 MWvDr395XyrFDW0MIlH9JOUDhTeDj6cyaGX91ni4aY6QVZcJpjxfEXyLNh2uNJQ4XeTdvNijund
 ZwQAhARYQOzejfsrulqiwj7mlBxsj6WiMsOEhSBlDCrpD0nxmBrr3jZK8gJP9GoP++oWjrRMxvt
 8JUmZaJe/nT8XihtBC7l9RLsjVFhEym8tWqrx/NlOtXYTUcm8dZESVkZHHcatWXLgsBT6uIxRKC
 RcxI=
X-Received: by 2002:a05:6808:1387:b0:574:54c:4e08 with SMTP id
 5614622812f47-581f1dee023mr642909b6e.64.1797363580443; 
 Tue, 15 Dec 2026 11:39:40 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:40 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:28 -0600
Subject: [PATCH 07/17] hw/arm/fsl-imx8mp: Do not map PCI window as
 unimplemented
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-7-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::22a;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x22a.google.com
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bernhard Beschow <shentey@gmail.com>

Now that populating the PCI window via iATUs is functional, it's no longer
necessary to cover the PCI window with an unimplemented memory region.
Previously, this workaround was required because the device model failed to map
all configured memory regions, which caused Linux to emit backtraces during
access attempts.

Signed-off-by: Bernhard Beschow <shentey@gmail.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/arm/fsl-imx8mp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/hw/arm/fsl-imx8mp.c b/hw/arm/fsl-imx8mp.c
index fbc094b7db..7d3be59d88 100644
--- a/hw/arm/fsl-imx8mp.c
+++ b/hw/arm/fsl-imx8mp.c
@@ -728,6 +728,7 @@ static void fsl_imx8mp_realize(DeviceState *dev, Error **errp)
         case FSL_IMX8MP_I2C1 ... FSL_IMX8MP_I2C6:
         case FSL_IMX8MP_OCRAM:
         case FSL_IMX8MP_PCIE1:
+        case FSL_IMX8MP_PCIE1_MEM:
         case FSL_IMX8MP_PCIE_PHY1:
         case FSL_IMX8MP_RAM:
         case FSL_IMX8MP_SNVS_HP:

-- 
2.43.0


