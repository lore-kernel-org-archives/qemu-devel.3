Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557DD606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MwP65+vo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjmK-0004uT-B3; Wed, 02 Dec 2026 07:49:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmC-0004tp-Au
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:49:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYjmA-0005MM-C9
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:49:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796215774;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=uxqHIBwZTEj0X3ykfx2Av5vwxcM3wl46QreIL5qM6Ns=;
 b=MwP65+vohrqq7MRZD1CwCfV5A35THIc7ZTd0fHf/7X1WbPqJtD600xYsvLA342VFRjsWRu
 S0g/RbD+A2Knh5jOOpqgrPnAtKirSeycuzLPRxVAbxMdn3xT6t6kV+dh4+vWYnGk4R9Hb4
 AvRwanj/nQ+mmKv7qNRn8acyo3J2pAY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-33-j_exQe08MgWgGlAc5s5Ovg-1; Wed,
 2 Dec 2026 12:49:27 +0000
X-MC-Unique: j_exQe08MgWgGlAc5s5Ovg-1
X-Mimecast-MFC-AGG-ID: j_exQe08MgWgGlAc5s5Ovg_1796215766
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 958DD1979201; Wed,  2 Dec 2026 12:49:25 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5DAF12F3; Wed,  2 Dec 2026 12:49:23 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH v6 00/17] vhost-user-gpu fixes
Date: Wed, 02 Dec 2026 16:49:09 +0400
Message-Id: <20261202-issue-4848-v6-0-c08563fa3dba@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNTWrDMBCG4asEraviGU0kOavco3Shn3GsQOMgO
 aYl+O6V00Vj3C4/mOeduyicExdx2N1F5imVNFzq0C87EXp3ObFMsW6BDWoAQJlKubEkS1ZGaqP
 20bLxJCq4Zu7S5yP29v6zy82fOYxLYbnoUxmH/PX4NsFy92d4AtlIx95B6BhDo46ZY+/G1zB8i
 KU84bNVK4vVagUEpDX54DZW/W9Vta1l6pxiY9hvLD1ZpJWlapHaVgUyWndhY/e/FhtY2X213jA
 Z462yFlZ2nudvZ3xi7KcBAAA=
X-Change-ID: 20261112-issue-4848-d49d6bd8e7b4
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4941;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=GhprCzhf5ZE4dWdAXC0oUXJNHmhqhu8Y7e9hev5afPg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrEBPOpMqdkfNcZpT6cr1zrtoCndXCk/zMZ2/E1
 zgjfcyxVPyJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxATzgAKCRDa6OEJdZac
 5br3EACgoewReInTY2plxYJBZlDLpIkme9JJdWyKzR9LTCgvtY2bS/66wVI2e9nfnpdcYgZ7P7s
 puqOYSI7Fwg+0KqhNtiEt2lSaCYlmf9tNrjDFjNywLWmeJ/RRKwCVNy12idyUkzDnp0HA2oL1tq
 +FMFTQwTlAcJfpg3fUl4aV2sWpixN5wABx/Ln9PnxUwsTlRyiVS8miElM12VkD/tD1N6UJfmou4
 +CgMe/yItiY2RTmYXCC1DOy+bOmq6pbSgtfFpdA7LJavsB0JgtNF6s0b5iBpvRFTfuc10j0F/Zj
 qa0yRCbMKOBUuNBLrbhepG0NkyVtAtyOBHIlhmbs4s+1rjtwcJy9/NJYLCGLTgzVitEoZ5lDlih
 f80fhmda+EouvgbCUbMwbIxs+p6XQ9gwPsj1hlw6/Xd54gV/+Hxcq79gqBkx9tnmabFRZSPbTzK
 zzbQ/KOmE1bs46AUbdswuB72mFjYUkS/+mOcPAzz1ngm4prTvg2VFVlGdm2v+bxtzJ94H/x9W1m
 hTU+RxGLrOOQ509jKgREfVfCP6fCKO25GhikLj1Lb3CqbBim36bLyQdfwICAELQmGOkhOpxizx3
 Y+prWNquWw7CGTIyh5YMqzrcMeBq8EAhZXA9ppeZnsCMAC2615Pm4dnMinxtwnEg74U3PLKF/EM
 643QZTop9tmmqzg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
      contrib/vhost-user-gpu: cancel the frontend wait when the queue stops
      hw/display/vhost-user-gpu: don't reply to a DMABUF update after a stop
      hw/display/vhost-user-gpu: keep the display socket while running
      hw/display/vhost-user-gpu: check the scanout size
      contrib/vhost-user-gpu: validate scanout bounds and format
      hw/display/vhost-user-gpu: fix the 2D scanout surface ownership
      hw/display/vhost-user-gpu: release the dmabuf on a 2D scanout
      hw/display/vhost-user-gpu: free the pending scanout surface on reset
      hw/display/vhost-user-gpu: resize the console on dmabuf scanout
      hw/display/vhost-user-gpu: honor the dmabuf scanout origin
      contrib/vhost-user-gpu: use the stride of the exported dmabuf

 contrib/vhost-user-gpu/vhost-user-gpu.c | 233 +++++++++++++++++++++++++-------
 contrib/vhost-user-gpu/virgl.c          | 123 +++++++++++++++--
 contrib/vhost-user-gpu/vugpu.h          |   7 +-
 hw/display/vhost-user-gpu.c             | 108 +++++++++++++--
 4 files changed, 399 insertions(+), 72 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261112-issue-4848-d49d6bd8e7b4

Best regards,
--  
Marc-André Lureau <marcandre.lureau@redhat.com>


