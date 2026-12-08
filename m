Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D77606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=xguCxJJA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=awA+1R2h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawfg-00035m-BB; Tue, 08 Dec 2026 10:00:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francesco@valla.it>)
 id 1xawfL-00033Z-Fk
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:40 -0500
Received: from delivery.antispam.mailspamprotection.com ([185.56.87.3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francesco@valla.it>)
 id 1xawfG-0007C1-Pw
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:37 -0500
ARC-Seal: i=1; cv=none; a=rsa-sha256;
 d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
 s=arckey; t=1796741974; 
 b=WXmk1IBIc3kZortVdPtP7zHMoKxw2tpVaQSpFfsgvajWMUoP88F90qR0LSj9QaEuzeOw2eQxgd
 FnVQlgaiugmZVKjrWLkBEdSIJF8Rqn8iFaUVavJYyvXT0a8rmz0UinShd99MsTws6vwdssc9rW
 AoFZ8NBbvh/DJe9IvnM2gnMMMc6ZX9PpW8ozqBO7TJq7UJFyTjz0K4N1zffHk6BDvZzQ+5I04G
 JKeHBbvC8LTWAzCj6En3SCIFEYba4YYGcOxFo8SbhkNYwUMO6jLZfWnMhPUbzl3kmNAGDUicW8
 rhatytRRxkk08c6VKybEBgnxEsyR0MapCoCPrTKZy4+rFA==;
ARC-Authentication-Results: i=1;
 outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
 smtp.remote-ip=35.214.173.214; 
 iprev=pass (214.173.214.35.bc.googleusercontent.com)
 smtp.remote-ip=35.214.173.214; 
 auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
 dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
 arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed;
 d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
 s=arckey; t=1796741974; 
 bh=s/qh040g5MPwkSAM30RBoWYKHn6Gqje3eiyWMBVB68E=;
 h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
 Subject:From:DKIM-Signature:DKIM-Signature;
 b=fQHWEhNWl4wWl3MDKqCyVpPCxz908C9jaoWZKcnWkqT/E43LQbeY99SjGi8JMz/xSVmgv/RPYH
 t6xuhM7KL+JHpERtIzmHUEHTSib228190JkCjW3ow63QjfZRq3hfgFmujqT+Oq1lV2bGJF215L
 JFgOxvuqWxDQ56yOb+6DKUYJBpUIxz/LWyPPVwfQfkc88R0+attH5U/pIhoqhbqXaQPUU3JC1c
 ehbl1QZF+V7AW/9kQaWQvbIoQqOIK2etZj4T1blm6IIJX0d523UO3opKKjhyI/gMYO3nX/RzYw
 puwJSIzZA4T+hzyrhWzUi+QOYhIGpUTyw0rcpBZgJUPOYA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
 :Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:
 Subject:From:Reply-To:List-Unsubscribe;
 bh=sUiP+nLXiAEEdl8XB3kpwklSSJ1W/P8I1v92BMZK5Lo=; b=xguCxJJA9MZp6HUPMal0sGh2aS
 IVZ3/klZ1ngz5nxChBGOeAeMp8DsLgxvwfsVt7Wfe9HM4jwflhOLD7m0kGZxPxMaoBQTajjN+MG24
 NXknvBN7oRDDnJ12wZ/G7wgaAO4hjopyV9UwAhMjvO608PKNi6atqdv4v6FndVUCQ/EA=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214]
 helo=esm19.siteground.biz)
 by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with
 esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384 (Exim 4.100.3)
 (envelope-from <francesco@valla.it>) id 1xawfE-0000000Ak8z-2qkm
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 14:59:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
 s=default; h=Cc:To:Date:Subject:From:list-help:list-unsubscribe:
 list-subscribe:list-post:list-owner:list-archive;
 bh=sUiP+nLXiAEEdl8XB3kpwklSSJ1W/P8I1v92BMZK5Lo=; b=awA+1R2h0HyCDQLWM+UHgeuZDO
 SEkS0NcV7cJJOthB69iELgwLtoBVC9hZPRCBg37hJOTfZ+kU+H8MfM05dhXdj+JzgsH55+h1lGU2U
 W1aVOLiunhnAcIfdrRUHn1bvjfkmUY6XbNchJ8FIyFXTxpMt5l5eQdCoiGL6/8YQfNdc=;
Received: from [79.28.115.6] (port=61843 helo=[192.168.178.175])
 by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <francesco@valla.it>)
 id 1xawf2-000000001sy-0LGw; Tue, 08 Dec 2026 14:59:20 +0000
From: Francesco Valla <francesco@valla.it>
Subject: [PATCH 0/4] Add vhost-user-can support
Date: Tue, 08 Dec 2026 15:58:56 +0100
Message-Id: <20261208-vhost-user-can-v1-0-d9c0399c4cd4@valla.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02OwW6DMBBEfwXtuSt5jQEvvxLlYJulcaVAgw1Kh
 Pj3OE1V9fikmTezQ5IlSoK+2mGRLaY4TwXoo4JwcdOnYBwKg1a6Ja0a3C5zyriWGgY3oWnE+5F
 rUqaBUvpeZIz3H+Hp/Oa0+i8J+WX5TSxyW8tSfsfAuyQY5us15rLcdWbUWrFn0p0ZHHlbazZOW
 SfkvLLMTRha+P+wr/7+hXmdsgzoH3gXrMm2pIiZrfSbhvNxPAFKtKQo8wAAAA==
X-Change-ID: 20261205-vhost-user-can-45ebbf931045
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Timos Ampelikiotis <t.ampelikiotis@virtualopensystems.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, 
 Cornelia Huck <cohuck@redhat.com>, Pavel Pisa <pisa@cmp.felk.cvut.cz>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 Vikram Garhwal <vgarhw@gmail.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2618; i=francesco@valla.it;
 h=from:subject:message-id; bh=s/qh040g5MPwkSAM30RBoWYKHn6Gqje3eiyWMBVB68E=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkS0rYBddM2VcgsWh3Uemy1ccIXpls2HV/Cw99KCTDN3
 fbR1WxmRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjCRiMMM/zMCGr5bbvA/yDV5
 ot7+t5ry1ip3Aiaf6rBU/DNbt2r+rEBGhtUrL1Qt/fleYNGBLX1q053Wtex7IdHwbeqa2e/UWM5
 /YmAFAA==
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - nongnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 63f019fb5f80c92a58386a9443de26f2
X-AntiAbuse: ID - 63f019fb5f80c92a58386a9443de26f2
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xawfE-0000000Ak8z-2qkm-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; 
 iprev=pass (214.173.214.35.bc.googleusercontent.com)
 smtp.remote-ip=35.214.173.214; 
 auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
 dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
 arc=none
Received-SPF: pass client-ip=185.56.87.3; envelope-from=francesco@valla.it;
 helo=delivery.antispam.mailspamprotection.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

this series adds support for virtio-can over vhost-user.Just like with
other virtio devices, the support is a simple glue layer between the
guest and an external vhost-user provider.

Patch 1 reworks a bit the libqos test server in preparation to the
new tests for vhost-user-can; it is however not specific to virtio-can
and can serve as a base to introduce more tests.

Part of the content of patch 3 was sent in 2025 as an RFC [1]; I kept
the original authors' (Timos and Matias) copyright and SoB tags, but
since I rewrote most of the code I decided to claim commit authorship
(after adding a Co-developed-by tag).
Timos, I tried to reach you without success, let me know if this is fine
or you'd prefer a different arrangement. Matias already confirmed it's
fine.

Tested with a Linux guest running the mainline virtio-can driver and
rust-vmm's vhost-device-can [2].

This depends on [3] to compile correctly on non-Linux platforms.

Best regards,
Francesco

[1] https://lore.kernel.org/qemu-devel/20251031155617.1223248-2-mvaralar@redhat.com/
[2] https://github.com/rust-vmm/vhost-device/blob/main/vhost-device-can/README.md
[3] https://lore.kernel.org/qemu-devel/20261208-counted-by-xe-v2-1-2b39428258ac@valla.it

Signed-off-by: Francesco Valla <francesco@valla.it>
---
Francesco Valla (4):
      tests/qtest: track virtqueues instead of queue pairs
      virtio-qmp: add virtio-can features mapping
      virtio: Add vhost-user-can and vhost-user-can-pci devices
      tests/qtest: add tests for virtio-can

 MAINTAINERS                               |   7 ++
 docs/system/devices/virtio/vhost-user.rst |   3 +
 hw/virtio/Kconfig                         |   5 +
 hw/virtio/meson.build                     |   3 +
 hw/virtio/vhost-user-can-pci.c            |  80 ++++++++++++++
 hw/virtio/vhost-user-can.c                |  65 +++++++++++
 hw/virtio/virtio-qmp.c                    |  23 +++-
 include/hw/virtio/vhost-user-can.h        |  23 ++++
 tests/qtest/libqos/meson.build            |   1 +
 tests/qtest/libqos/virtio-can.c           | 174 ++++++++++++++++++++++++++++++
 tests/qtest/libqos/virtio-can.h           |  35 ++++++
 tests/qtest/vhost-user-test.c             |  86 ++++++++++++---
 12 files changed, 492 insertions(+), 13 deletions(-)
---
base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
change-id: 20261205-vhost-user-can-45ebbf931045
prerequisite-change-id: 20261205-counted-by-xe-31861019998e:v2
prerequisite-patch-id: 2c4fb2f110f934ef378ace8bcf77879851ca0caa

Best regards,
--  
Francesco Valla <francesco@valla.it>


