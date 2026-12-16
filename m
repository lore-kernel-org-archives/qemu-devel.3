Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC44606A32C
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VBXLs/LO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdpLt-0000WF-65; Wed, 16 Dec 2026 08:47:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xdpLd-0000S5-4O
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:47:13 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xdpLZ-0000Ds-RW
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:47:11 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so17373375e9.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797428828; x=1798033628; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=meB2heaCwNzlMpJ2UJzP7uqLqTNzVidz5q70qhgG2Ns=;
 b=VBXLs/LOjnu9FNkU1+nSD0aOTiZlKmBjsWxYjLnrE5zKNv9h7hgTMMz5o+kqupsoTi
 bIrOHv5f0NSmPYYIht4hjJaLGL8bcgCYaIkvq3m3Xt27glVNaqqwsCN+9oDw5jAmDjnn
 CIlDCn6eUBUdCc/2YIZA+2wDvEi6aG+R+x09Fcx8PpW8zMCK/4m/hbGGzL7ruVC/Kdmj
 TudMYiWzOqDtoVPq0VJSLM/32WwMJWhMSHNidEFzC3uA+C9kX7jSghINglHPWYn6OiR6
 Jx0PVLaaZLd0s84lotpOZNLSqV9jXdLkIa1bhSautqFl31BddNF3AJk/y2+dCUZwjh0k
 UvRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797428828; x=1798033628;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=meB2heaCwNzlMpJ2UJzP7uqLqTNzVidz5q70qhgG2Ns=;
 b=oKoGJs2Fl2WmTihbTNQXMATNxaBY30EX5/HNFMhanH98SHrp38o1Sry78p+9PBbSQ2
 XOKtEnEOD+Sdp8/5ibpCr1VGpRi0hLiMTXCyxrKfpeYJx5V5IBrmfRhj7P6GRzxhkYCc
 VdiPhfELCgBqG7+oNbnZ3M3vikikYkZEIcobHR0v4Ho0sEaSQCWNwOjBSEqoRfRnyX0Z
 14wgSlMQb7xwiWRkRNjpfFgUeNlECnXXrhp0J/fqvnnAFHyWh0vS5f27ILt9MjR8UdWx
 KtbAh7frFIqB1Sn/w4ziZWbEUexA2t9/oZ9TaQhsZsdFcEHx3s6PeN1VvEpqgO8tAEZ7
 KQMg==
X-Gm-Message-State: AB4q+uGs0SBtJafDv+qfceUR/lnireEqt7B8fQ9oDkVK0DbLm+D0aTLw
 KBu8rl9XOMQH2cLXUgDQuOVmummPFf93Foi92TTrwNi3JS23D8Ivv1SwsZ8HEU+D4x8=
X-Gm-Gg: AZFdTZeItRUqKkMBG7aMjmzb40Ax0dxlCov21amJvsWJinMnYHlnvPDwzrXLo77XAzw
 kP4sXy97Fteb/wqk2Tk97/U56MC7Eb6wH200XrXHICv4VocCHLMY8pKZ9Asnkbd58XCgnmXAS5Z
 CLBT5CovOWR5nv0FmfMzVnyf+DS9XJDCPWfvXuCGNb7CcMuV113PczE65ZI5sRwWms3hZ1BV2LT
 56pvbkSy0sV9NX3mbn4jWoEHpl8Ow5a3yyFlDoY9ej2CAGmZV6w7QfJm0fQti8dD6e6JeF6W/tK
 ll1Su/sdqpEL7a28JIoEhCy3jVcocr+8udLPYLs/9ScScfxHN5HyzafQZ2NUAkG82Vh0LdRSgS/
 4Y9DA80as0aCTn5NXBMOxxaouJrPa54Cqm8PxzdqUtvuB3orDmC0B4GZnRkjser+gG2ASl3VfPi
 fic7Fuz326HiYnUk1pyBpIudMWNb7DAQaCEBYfLFifXjVa/a1BtCzdZVmbO8a11QVZrc7dqGfdr
 ExhmvvWRs6nASFNfYu+djnOQzdcNR6fy13aZbwnolLEw2dzqDryQcTbFXg0SMWF6N6VUvYotD4m
 R9nFAYiX+wyl1KMG4WyVOgNl8/NQJAYY7ExgV84EJJCshNopRyYLKA==
X-Received: by 2002:a05:600c:4e12:b0:4bc:39f8:eaec with SMTP id
 5b1f17b1804b1-4bd936bc2f9mr46697415e9.15.1797428827580; 
 Wed, 16 Dec 2026 05:47:07 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:a887:2811:1ec:97fa])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc1e6csm106553005e9.6.2026.12.16.05.47.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:47:07 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Subject: [PATCH v2 0/5] RME-DA capabilities for PCIe Root Port
Date: Wed, 16 Dec 2026 13:46:53 +0000
Message-Id: <20261216-jmac-pcie-rme-extensions-v2-0-1e16da9033a4@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAE2WImsC/3WNQQ6CMBBFr0K6dkw7AgZX3sOwgHaAIdKSFgmGc
 HcpxqXLl/z/3ioCeaYgbskqPM0c2Nkd8JQI3VW2JWCzs0CJuZKI0A+VhlEzgR8IaJnIxk8A0rX
 OpDKpuTZiv4+eGl4O9aP8cnjVPekp+uKi4zA5/z7as4q7X6b4n5kVSECFBlNZZPmF7k+2lXdn5
 1tRbtv2AYc4Dw/TAAAA
X-Change-ID: 20261022-jmac-pcie-rme-extensions-ecbc501d4d7f
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Jim MacArthur <jim.macarthur@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
X-Mailer: b4 0.17-dev-6be7c
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x336.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds optional capabilities, all gated by options, for the PCIe Root Port
device: 
- The TEE flag in PCI config space (x-tee-cap)
- IDE (Integrity & Data Encryption) in the PCIe config space
  (x-ide-cap)
- RMEDA DVSEC PCIe capability indicating TDISP is present (x-rme-da).

These options are given the x prefix because we do not actually
implement any functionality, just advertise the capability. These are all
capabilities which will be used by later patch series to implement RMEDA
(Device assignment) for emulated Arm systems. It's likely those future
patches will set all these flags to be on by default if the x-rme option is
given for the machine.

This is a rearrangement of original work done by Pierrick Bouvier
<pierrick.bouvier@linaro.org>.

Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
Changes in v2:
- pcie_add_dvsec_capability has had some useless arguments removed
  and some intermediate variables removed.
- Patch series has been reordered, to add the RMEDA DVSEC capability
  first, then TEE-IO and IDE.
- x-rme-caps is no longer a flag for the Root port; there are now
  separate flags for x-ide-cap, x-tee-cap, and x-rme-da.
- Since the patches have been heavily rewritten, I've changed the
  commit author to me on all patches; this is not to diminish Pierrick's
  contribution, but to avoid him getting the blame for any problems this
  series causes.
- Commit messages and comments have been rewritten following comments,
  particularly removing references to the 'legacy' PCI capability space.
- Link to v1: https://lore.kernel.org/qemu-devel/20261029-jmac-pcie-rme-extensions-v1-0-212d2409563e@linaro.org

---
Jim MacArthur (5):
      hw/pci-bridge: Add pcie_add_dvsec_capability helper
      hw/pci: add DVSEC RMEDA capability to PCIe Root port
      hw/cxl: Use pcie_add_dvsec_capability
      hw/pci: add IDE + TEE capability to PCIe root port
      hw/pci: Add some more comments in pcie.c

 hw/cxl/cxl-component-utils.c       |  5 +--
 hw/pci-bridge/gen_pcie_root_port.c | 66 ++++++++++++++++++++++++++++++++++++++
 hw/pci/pcie.c                      | 54 ++++++++++++++++++++++++++++++-
 include/hw/pci/pcie.h              |  6 ++++
 include/hw/pci/pcie_regs.h         |  8 +++++
 5 files changed, 134 insertions(+), 5 deletions(-)
---
base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
change-id: 20261022-jmac-pcie-rme-extensions-ecbc501d4d7f

Best regards,
--  
Jim MacArthur <jim.macarthur@linaro.org>


