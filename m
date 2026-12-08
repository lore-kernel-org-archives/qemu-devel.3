Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E00606A339
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aIupe6Zb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaw9h-0007Jo-Om; Tue, 08 Dec 2026 09:26:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9L-0007GA-4M
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:26:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xaw9F-0004Rl-R3
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:26:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796739989;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=yt9IH2hyj4LEYzAL8kOf/H3RGNzLnlbgj7L/4qXurzU=;
 b=aIupe6ZbS1mAEzMXSxLB7y6tMNo+P2s/zRFLTYwnclxkZSJzRGctQ2uX2OcggM9KA/P0Ax
 Gu/eZhNc3W5qZgOAr7oEw5H6l6psxAqDtO4djyRizy3qe3eanA6r8sdSKHtPOHcEywatqu
 ciX4PvaFc3jkZ2Bqlq7S6UiKQ15BLp4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-314-aRr6DsjpPbq23x1e1_EABQ-1; Tue,
 8 Dec 2026 14:26:24 +0000
X-MC-Unique: aRr6DsjpPbq23x1e1_EABQ-1
X-Mimecast-MFC-AGG-ID: aRr6DsjpPbq23x1e1_EABQ_1796739983
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8E24519B9A85; Tue,  8 Dec 2026 14:26:22 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 81EC130003AA; Tue,  8 Dec 2026 14:26:20 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH v7 00/17] vhost-user-gpu fixes
Date: Tue, 08 Dec 2026 18:26:06 +0400
Message-Id: <20261208-issue-4848-v7-0-9b49b13a721b@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XQy2rDMBAF0F8RWmeKHmNJ9qr/UbLQY1Sr0DhYj
 kkJ/vfidFEbt8uBe+4w8+CVxkKVd+zBR5pLLcOFd8yeGI+9v7wTlMQ7xpVQRkqpoNR6I0CHDhK
 2yYTkyAbkJ8avI+Vyf5a9nX/megsfFKe1YU30pU7D+PXcNss192fxLEGAp+BlzKSi0K8jpd5PL
 3H45GvzrLZW76wCAUZLlGgMhugPVv9vNQhoHWH2mqylcLC4sQp3FkGAwrbVEa0xOR5s82uVkDv
 bgIBgCa0NTjsnD9Zs7f5XBgRE4Rqjs9cp7O9dluUbgfXMzuMBAAA=
X-Change-ID: 20261112-issue-4848-d49d6bd8e7b4
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=5413;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=MkKj+jP1K18Y6jKxQfHBqyHvK1o1hYxpwc0TAlDQb2U=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGBOI9JNhYrCcFln2eL7HywcFQXZv7IMSPO8bW
 GlCMetfhkSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxgTiAAKCRDa6OEJdZac
 5e6uD/wNwozeCR56GJdYmPaA5oJBfh8V1pmrx0L0xfzdlmR0WYxaIbGhWz2o47HekrqmhlwoNfK
 8SwdS8yPd5H+9tSP11hNom1Ec1dPyn4a8Kiqz5B52qgbjzsHrkrrUXzP4rck1DwxTRnIl97jhNW
 ONkGYE0hVSTyfLRgWNUP08CRGj42+CWqOgDHwI6MTfKFDPEVMisXALURMcBXGgmEPrJaHf7Lh6y
 CaCJ959z3Wf6e3VzLG5HMVwyA4BGnrywyIxse4CZLosRSeglqnHCBpDykAE8mQ7z/A6jpN27c6o
 oACU8xnQKDjp0Ojf9CNEakjSseObbh/buaslAwdQjf2q5RkKer8B6CQGBuLoE4WdtJu2iOD+xZu
 ei6KbSWpraPjWdm9nk0T95+2TOAmBZ5YnQZ1IxC5/S2oIt91TVa5LNEfv8lW6P40ZQG7Hz7XfYP
 tG1aY13/j9QzItf1HyoHQJ73LTaM2b7hXO18wmzjAihiSjTYJZiMKpjhs7xdEW4Wd9EV5J9Wuj/
 nlcLyAWCDrQGJZrC2eDaMoYOA5K+e+TUlKw+/7nxRmo2UJdlizGTuASypEMc2ZO41RJ/23/pSXp
 nDgwKEM+HVyWJQRhHjV+Ta/k2QGxOJ5U2Aqa46Ok/DmIKkp63ly98n/gtksXSew4jQGaCC7hscd
 GNhydG6/KZUhKhQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dmitry reported a handful of vhost-user-gpu issues (#4847-4849): crash
when a command waits for a reply and a fence is signaled (#4848), guest
losing display when the device is restarted (#4849), or main loop
spinning on bad descriptor (#4847). The first patches address those.

The rest are problems found while working through the code: scanout
sizes are not checked, the 2D scanout path frees a surface it does not
own and leaks the dmabuf, the console is not resized on dmabuf scanout,
and the exported dmabuf is imported with the wrong stride in some
setups.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
Changes in v7:
- address Akihiko's v6 review:
 - vg_set_scanout: only update on success
 - keep enough state to consume the outstanding reply on queue
   stop/restart
 - drop dmabuf format check
 - share the scanout validation logic between virtio & vhost-user
 - fix a fd leak on error
- Link to v6: https://lore.kernel.org/qemu-devel/20261202-issue-4848-v6-0-c08563fa3dba@redhat.com

Changes in v6:
- address Akihiko's v5 review:
  - keep the display socket when the control queue stops, close it only
    when the frontend sends a new one, and resume the control queue after
    accepting it
  - do not report a send failure for resource unref and scanout disable,
    since the operation has already been completed on the backend
  - validate scanout bounds and stride in the backend too, so invalid
    scanouts fail the guest command instead of being silently dropped
  - validate the scanout size before clearing the previous surface
- add "hw/display/vhost-user-gpu: honor the dmabuf scanout origin"
- check the dmabuf stride against the scanout bpp in the frontend
- reject multi-planar resources
- Link to v5: https://lore.kernel.org/qemu-devel/20261201-issue-4848-v5-0-b7e477b83881@redhat.com

Changes in v5:
- split "reset the frontend socket on stop and start" into smaller patches
- loop on short reads/writes instead of failing, use MSG_NOSIGNAL
- only complete the pending command while the control queue is started
- add scanout size and dmabuf bounds checks in the frontend
- free the pending 2D scanout surface on reset
- vg_wait_cancel() takes a "complete" argument, so that completing the
  pending command on queue stop is explicit
- resume the control queue when a cursor update fails to send
- add "don't reply to a DMABUF update after a stop" and "keep the display
  socket while running" frontend patches, before the matching backend ones
- check the scanout size on both 2D and dmabuf paths
- split "fix scanout bookkeeping on the 2D path" in two
- log invalid dmabuf scanouts as guest errors
- move the #4847 fix earlier, add Fixes: tags
- Link to v4: https://lore.kernel.org/qemu-devel/20261124-issue-4848-v4-0-24993c4766fc@redhat.com

Changes in v4:
- replace vg_wait_drop() with vg_wait_cancel() when queue stopped
- drop patch 3 & 4 #4846, waiting for Akihiko series ("[PATCH v3 0/9] virtio-gpu: Do not wait for the main thread during reset")
- Link to v3: https://lore.kernel.org/qemu-devel/20261113-issue-4848-v3-0-98e4fa3e77eb@redhat.com

Changes in v3:
- fix crash on finalize
- replace Dmitry email address
- Link to v2: https://lore.kernel.org/qemu-devel/20261113-issue-4848-v2-0-631414664bca@redhat.com

Changes in v2:
- add "hw/display/vhost-user-gpu: reset scanouts on the main loop"
  patch, similar to virtio-gpu
- add Tested-by tags
- Link to v1: https://lore.kernel.org/qemu-devel/20261112-issue-4848-v1-0-aeba1cfe2c03@redhat.com

---
Marc-André Lureau (17):
      contrib/vhost-user-gpu: don't fence commands waiting for a reply
      hw/display/vhost-user-gpu: don't set an fd handler without a socket
      contrib/vhost-user-gpu: don't raise SIGPIPE when the frontend goes away
      contrib/vhost-user-gpu: handle short reads and writes on the frontend socket
      contrib/vhost-user-gpu: report frontend send failures to the guest
      contrib/vhost-user-gpu: stop waiting for a reply on socket failure
      contrib/vhost-user-gpu: recover the control queue after a stop
      hw/display/vhost-user-gpu: don't reply to a DMABUF update after a stop
      hw/display/vhost-user-gpu: keep the display socket while running
      hw/display/vhost-user-gpu: check the scanout size
      contrib/vhost-user-gpu: validate the scanout bounds
      hw/display/vhost-user-gpu: fix the 2D scanout surface ownership
      hw/display/vhost-user-gpu: release the dmabuf on a 2D scanout
      hw/display/vhost-user-gpu: free the pending scanout surface on reset
      hw/display/vhost-user-gpu: resize the console on dmabuf scanout
      hw/display/vhost-user-gpu: honor the dmabuf scanout origin
      contrib/vhost-user-gpu: use the stride of the exported dmabuf

 MAINTAINERS                             |   1 +
 contrib/vhost-user-gpu/vhost-user-gpu.c | 332 +++++++++++++++++++++++++-------
 contrib/vhost-user-gpu/virgl.c          | 100 +++++++++-
 contrib/vhost-user-gpu/vugpu.h          |  10 +-
 hw/display/vhost-user-gpu.c             |  90 +++++++--
 include/hw/virtio/virtio-gpu-scanout.h  |  35 ++++
 6 files changed, 471 insertions(+), 97 deletions(-)
---
base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
change-id: 20261112-issue-4848-d49d6bd8e7b4

Best regards,
--  
Marc-André Lureau <marcandre.lureau@redhat.com>


