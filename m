Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF155606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AnwNusGt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe3t7-0007Uy-AR; Thu, 17 Dec 2026 00:18:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3UWQjawsKCgg0w2zi3xivliowwotm.kwuymu2-lm3mtvwvov2.wzo@flex--souravpanda.bounces.google.com>)
 id 1xe341-0001ht-TK
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 23:25:57 -0500
Received: from mail-oi1-x247.google.com ([2607:f8b0:4864:20::247])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3UWQjawsKCgg0w2zi3xivliowwotm.kwuymu2-lm3mtvwvov2.wzo@flex--souravpanda.bounces.google.com>)
 id 1xe340-0000o3-9u
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 23:25:57 -0500
Received: by mail-oi1-x247.google.com with SMTP id
 5614622812f47-5804a635d4eso406344b6e.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 20:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797481554; x=1798086354; darn=nongnu.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gi1NhJotb1EistNQkcXnAuCaCI05NiB5lSXqoJhm5/Y=;
 b=AnwNusGtu0ewukpLTI8hYxBqIl83dlyCHVkA9/lXWrhHswPntzQrIrQ+xJ6FpPURnB
 svTk07XB6YefyTetItv3DgyKTUKqnnX2IdZrAVeiN2bir/TNorzTYdnFbO6ayAx/HY+z
 WrlZrXaHFAqEybNOPjn2w0y7KWgZs10cdSNLJe0ODx/xOxn4r0Cy+oTww9u6MVrif1Fr
 lk9ZkZKov4XILM2ZnY7xSL5g2LGoLkYB89yG5efPLFa2tFeso8svVXSeQ1S0IARLMhgJ
 MATTDo78VGwUk/5l79jPI1l6c+6eW7ZEPtCCAcmOP8evrP+9o/SMBqgh7RJE/eppVHGZ
 dmCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797481554; x=1798086354;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Gi1NhJotb1EistNQkcXnAuCaCI05NiB5lSXqoJhm5/Y=;
 b=oPuzWctzl935HI1Xo1GntFU+emjq+VN2Lgjthf1bP5mB2fqrriNec+wbv5iTpTB68U
 1VJ1dUs7YD7JetiO5QWpB+2cjGAYVqyEg2iCPzZeqBw6zY4gt064lw0ZyR5USsYq0idE
 Djb9vvl9Ao5LQCkL+xq8fTlR+4AP2wY6WfIlXu4E4k9+qIRpfl4PgfAUJOVWLoxI8HrW
 2PuiK/MUMDDdLS4CnrUsnWXPhUdCW2ToBhEvx3F6bfFbZ+Mwqcl5jcV2kuQmTXmkQy5E
 yaE0HuT1KdmiEpIhM/C8CzZyYX5wFyWnjDYaONS2zJihGug288EK1Z6DieqAcz7Ky6vg
 u5Lg==
X-Gm-Message-State: AB4q+uECc5LSmegIDiPO7KqslZ9AVt52t+vjuFTVy709slmJZUQi7h3W
 IPJE+hYeBVg1e5i+fiJtAGTv+XZ+1vLGofgVhlFn+EJCWeWqNWGQxByg1raDWa0ZrdUmtW6pDRV
 HyepqktmSAEpdaIs2oHO09UrLhCXUgZFIDItXDzAMqfa2qI0N+GSSz73Hdw4qGFRSGhKYbFkANz
 iK5HNbb5WxFkH0v/SxF2Ydzg/Fyd4kCX+8SQ+HRULrEXNjAHcft4gq1kwRg9POZw==
X-Received: from jabfx14.prod.google.com ([2002:a05:6638:1e0e:b0:624:4683:b9])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1487:b0:510:7dc8:5ff7 with SMTP id
 5614622812f47-58272978855mr369289b6e.19.1797481553828; 
 Wed, 16 Dec 2026 20:25:53 -0800 (PST)
Date: Thu, 17 Dec 2026 04:25:49 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217042552.1929711-1-souravpanda@google.com>
Subject: [RFC PATCH 0/3] virtio-pmem: add VIRTIO_PMEM_F_DISCARD
From: Sourav Panda <souravpanda@google.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, pankaj.gupta.linux@gmail.com, david@kernel.org, 
 cohuck@redhat.com, pbonzini@redhat.com, pierrick.bouvier@oss.qualcomm.com, 
 souravpanda@google.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::247;
 envelope-from=3UWQjawsKCgg0w2zi3xivliowwotm.kwuymu2-lm3mtvwvov2.wzo@flex--souravpanda.bounces.google.com;
 helo=mail-oi1-x247.google.com
X-Spam_score_int: -95
X-Spam_score: -9.6
X-Spam_bar: ---------
X-Spam_report: (-9.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 00:18:41 -0500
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is the device side of VIRTIO_PMEM_F_DISCARD, for trying the Linux
series below.  The feature lets a guest tell the device that ranges of
a virtio-pmem region are no longer needed; QEMU punches the holes in
the backing file and the ranges read as zeroes.

It is an RFC because the feature bit is not in the virtio specification
yet.  The specification change is under review:

https://lore.kernel.org/all/20261215034222.3075178-1-souravpanda@google.com/

Linux driver and device-dax series:

https://lore.kernel.org/linux-mm/20261214030448.2826328-1-souravpanda@google.com/

To try it, with the kernel series applied in the guest:

    -object memory-backend-file,id=mem1,share=on,mem-path=pmem.img,size=4G
    -device virtio-pmem-pci,memdev=mem1,id=nv1,discard=on

Then, in the guest, create a device-dax instance on the region and run
the selftest from the kernel series:

    DAXDEV=/dev/dax0.0 tools/testing/selftests/dax/devdax_discard

The allocated size of pmem.img on the host drops by what was discarded.

Patch 1 adds the definitions, patch 2 the device support and patch 3 a
qtest.

Sourav Panda (3):
  standard-headers: virtio_pmem: add VIRTIO_PMEM_F_DISCARD definitions
  virtio-pmem: add a discard property
  tests/qtest: add a test for the virtio-pmem discard request

 docs/system/devices/virtio/virtio-pmem.rst   |  23 ++
 hw/virtio/trace-events                       |   1 +
 hw/virtio/virtio-pmem.c                      | 172 ++++++++-
 include/hw/virtio/virtio-pmem.h              |   6 +
 include/standard-headers/linux/virtio_pmem.h |  49 ++-
 tests/qtest/meson.build                      |   3 +
 tests/qtest/virtio-pmem-test.c               | 385 +++++++++++++++++++
 7 files changed, 636 insertions(+), 3 deletions(-)
 create mode 100644 tests/qtest/virtio-pmem-test.c


base-commit: e2374801a0d8201897006c43ff05173d44308fd8
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


