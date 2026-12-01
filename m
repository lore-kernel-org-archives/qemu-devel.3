Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1E4606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b0soWPw9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMsp-00045P-NG; Tue, 01 Dec 2026 07:22:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMsk-00044B-WB
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:22:51 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xYMsY-00060x-S7
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:22:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796127758;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=jyOxxAQSmEewx8Vtb056zLT5FhV96k0fwCGmX1AZEfk=;
 b=b0soWPw9Muf7sZAog/6QF2CV7RKJVYKuW2JxyfbYTl5BxPdBxGwcCYJxQYqaZKbPC2+VSS
 l9Sx+x9/+vztTlXBSsdsU17uJ85MfYobc+oPtBrm+lXFAN0Cu0UpSN/RfNgHWNA/Jla0iG
 ziv3uz4hkw6RKaHkJN5fpiZ8S57j0z8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-58-EZ0OU7wNNBScP_Q6tYhtAA-1; Tue,
 1 Dec 2026 12:22:13 +0000
X-MC-Unique: EZ0OU7wNNBScP_Q6tYhtAA-1
X-Mimecast-MFC-AGG-ID: EZ0OU7wNNBScP_Q6tYhtAA_1796127732
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BD3B1180AD40; Tue,  1 Dec 2026 12:22:11 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 790CE347; Tue,  1 Dec 2026 12:22:09 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH v5 00/16] vhost-user-gpu fixes
Date: Tue, 01 Dec 2026 16:21:55 +0400
Message-Id: <20261201-issue-4848-v5-0-b7e477b83881@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNTQ6CMBCG4auQrq2h7VjAlfcwLvozSE0U00KjI
 dzdghsIuvySed4ZSEDvMJBjNhCP0QXXPtI47DJiGvW4InU2bcJzLhljnLoQeqRQQkktVFZqW2K
 hgSTw9Fi71xw7X7479PqGppsK00XjQtf69/wtsunuZzgymlOFWjFTIze5OHm0jer2pr2TqRz50
 oqV5clKwYCBlKCN2ljx34pkqxKhVgKLAvXGwsJyWFlIlkNVCQOFlLVZ2XEcPxhnSFprAQAA
X-Change-ID: 20261112-issue-4848-d49d6bd8e7b4
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4027;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=nsry7yV/2KpnvLCgiTk/AtsGGH0gS7HntHQyXVDGTfg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrDrvtVBFKP0+eUWeAMwVb2qxxeu92+NGErxWh1
 ZGLMSQO5y+JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaw677QAKCRDa6OEJdZac
 5cVeD/0dx4/7c4/JSOuTytMDJt2wPa5I+VYzNXiskSCydurVLjyXWQ5WARzYRvYm1QcmQl+F4N7
 zdQWHCsNElQaWopWJ/1taAFleOJMAVI3ki24xuqBYKRmkliLEndR8y1n8x3PdibacWWqE9i5tR5
 elJHlJGOUBCAYktAVzGeTTt7UbknOIUfYmA2RKYqK9+5vwVqZd55kgs4MqZTNYcZaMyRllz5Gbc
 j2j/2bXoBKIJJyaEh247siuJqBF0RFH3HPBntU0d2fgZX1yrZ2bT8NTGcGg3Z970R5VMtVpbi+d
 4HpH+yi04Z39A0trAvH6Ezrf4qtQpaIuVxf3C/T7pp/hHn5hfPM8AY1kjhKnPU5QzGbfvSgIYZw
 yAkYQOUVeU7FOepP7pjyqINzmvlohTFjkU19BCHrvZrE+LXwRckB/hsmjy/Z0q4fiAOQdfXUI+m
 ngPPYvB+Y+PrHCP+1o8WWTx8jSy12pEYu2eIzuzS+yWTl17yD2roBTyVVey8rxqWUHZkoCPzFvA
 383d28d8O/ooQO9JuN+VdUW28fhcc2hnqhtPAgYUsUFhYpumfKBrqIVhWviQfwadOn7RAqDc5GX
 T4u5AIVbSsxW9iBwk93mN7Xxc/QolSvoqH0Y4Ml3eObEr4LR8lIkgyH1HkoxvAE7mdX52bR7OoS
 TGBMhNM744Lq+fg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Marc-André Lureau (16):
      contrib/vhost-user-gpu: don't fence commands waiting for a reply
      hw/display/vhost-user-gpu: don't set an fd handler without a socket
      contrib/vhost-user-gpu: don't raise SIGPIPE when the frontend goes away
      contrib/vhost-user-gpu: handle short reads and writes on the frontend socket
      contrib/vhost-user-gpu: report frontend send failures to the guest
      contrib/vhost-user-gpu: stop waiting for a reply on socket failure
      contrib/vhost-user-gpu: cancel the frontend wait when the queue stops
      hw/display/vhost-user-gpu: don't reply to a DMABUF update after a stop
      hw/display/vhost-user-gpu: keep the display socket while running
      contrib/vhost-user-gpu: accept a new frontend socket
      hw/display/vhost-user-gpu: check the scanout size
      hw/display/vhost-user-gpu: fix the 2D scanout surface ownership
      hw/display/vhost-user-gpu: release the dmabuf on a 2D scanout
      hw/display/vhost-user-gpu: free the pending scanout surface on reset
      hw/display/vhost-user-gpu: resize the console on dmabuf scanout
      contrib/vhost-user-gpu: use the stride of the exported dmabuf

 contrib/vhost-user-gpu/vhost-user-gpu.c | 232 +++++++++++++++++++++++++-------
 contrib/vhost-user-gpu/virgl.c          |  70 ++++++++--
 contrib/vhost-user-gpu/vugpu.h          |   7 +-
 hw/display/vhost-user-gpu.c             |  98 ++++++++++++--
 4 files changed, 336 insertions(+), 71 deletions(-)
---
base-commit: fae886567b48c672977acde6b775dd7e2d2121c1
change-id: 20261112-issue-4848-d49d6bd8e7b4

Best regards,
--  
Marc-André Lureau <marcandre.lureau@redhat.com>


