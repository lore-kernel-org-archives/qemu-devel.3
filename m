Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A2F606A33A
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CnCp75t0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Zt0yjUP6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaa8Q-0007wS-Dr; Mon, 07 Dec 2026 09:56:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xaa8J-0007uZ-KC
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 09:56:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xaa8H-0007vj-Tl
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 09:56:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796655361;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=oXTFZYRMAn6D1XU5foi7DSpzkoSWs/PFcyM2RWMnitA=;
 b=CnCp75t0I7l5xGPEhhRn0y9r37FmE52bYxOkBgIMs1pwHBLnc9s2nY9pZBPpyzCscuMQZw
 Q5Gdh3yZ9DBsEqa3EhHfeOOAH16RL4nSCAJTKrkwy3j2uR3SizVbHPMUdfHzX0pgp81RXH
 NLOAl1awNsY+IICKVVeLajGa0JSRZHc=
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com
 [74.125.82.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-681-YSgBGK8-NsO46hdV910CNw-1; Mon, 7 Dec 2026 14:55:58 +0000
X-MC-Unique: YSgBGK8-NsO46hdV910CNw-1
X-Mimecast-MFC-AGG-ID: YSgBGK8-NsO46hdV910CNw_1796655357
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5d5f5190fso3236488c88.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 06:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796655357; x=1797260157; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oXTFZYRMAn6D1XU5foi7DSpzkoSWs/PFcyM2RWMnitA=;
 b=Zt0yjUP6vHdAwJp/Ga5Ub6zXXRDXMgOajG2RWnrRTQWfhQlKgeedhjvxCEWDUIn56G
 tN7AJVAAo/YV5IIN0Oy3VMXyigdt1t5hltA9q5KgoCS96unRScaxpkfVZa9UN8d6MTdZ
 IzUdgYCq3S70Gfr1NwNdXnx8VP5NZu9Cg+gsvM1yoishBbKGRljStjnuTupJ9czHY98H
 DGbF4yqwJy9ZJA9ebPUVHxHhNWfjIFP2vJj2CiM/vt2Qq8zGKEDgfEg4DNA4yUTMK6DN
 Ujcp4MaxRAlUruYwz2HGDGN4eNvTss01lWAzm09ITWR/c4bU7RkOplLCVEEFpdxp8N07
 fagQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796655357; x=1797260157;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oXTFZYRMAn6D1XU5foi7DSpzkoSWs/PFcyM2RWMnitA=;
 b=JKmUHX6Vzj5hAvRVhj5eEjyv32edCpw6Js5jRo67pZyBOVEVj/2nnSPvr1pNzK2c1O
 h4BLSxe6Dd3+nXWSohOwvfiAwO2AxW2xo8WRgm5PQleCjqFfPSErg2T2MQAFF7iRI7Lw
 pV+W/4dewo4uMulX4DPgNRm0rb/2aenmnvQOFwM+blYQGbtZRblxs4USW2mgbWAhWOpQ
 OR0Ek7SrGAtvkJJlTzJJfCpmJPZraojBmMj0omMpb9y7rnla96Z2mHr9mTs78Fqw3umi
 BFpQj+Wtu+lor5n0nqR+1H8svPamD+tsR1hfE+VfPZYshxcSVs+8IKUFmjC6IcyWuOVS
 Q+Kw==
X-Forwarded-Encrypted: i=1;
 AL+hErG1S4T/3bR5my5PXeQcPnagG/QA5zVDiTVLPmVM58rlGD/ZEYR4OH6ygnT7LnyC+qrowglsE8BwQ1XA@nongnu.org
X-Gm-Message-State: APuU4Z/jnES8fJlSmbvYKZjM2qG1KlneopFShaJrXAdQ5k3PteY+4wpR
 /U5/BLnMVldsdMHCW4XhOop6QMt09XfGZMGsxmi/1Vl+SxghYcbBUTuXlg4m6OoeEEJMIEDWPFl
 jJexCWdaUQ9MKoRhBHMWlg3gh2SkVFYOjmCV1OqEKS6duE/vSBt+yyJMY
X-Gm-Gg: AZFdTZcuWKsbGSb9FxZkpYyZvl/gnlRYFLS0aXCXRJM4WvpzQ/n8xQbUfH2Feuk9OQn
 fm4WHy0F7vH4fYaxUydGyeVSZSaiO5/IygWQhYF6npm+nmIC5yvf2kJ7DccA5kPW4LXoM/wPY60
 gvhX/zatlC+nPWBeNBYicYOckDRoaH7rt9J0t/0opuLgcf9p7lNeSf0PIo/JUqB+agWMx3YV42R
 xZD0DLvTZ3kwWh3Q68Gaojz/LLWRoCiFTIYU2KHsfjuW/KzRufK7EO9TcaZLZDMJ0OqTPIv06Mt
 nAkggfz1fuhLC0LzezIJNE8Trv0ohGYZQNzcko0Oq78iYer/6JC+yYKX+7WlHjmKErY3x9pZf+E
 eLNzLfQxTOwkIrblzB4m2bfRtox84JRcWwSjPoGDTLcOe2W3aFfejsQ3XaT8+QUg6wwZAHKDxMm
 j3TeKRCH1SgA==
X-Received: by 2002:a05:701b:220f:b0:1b5:330f:6232 with SMTP id
 a92af1059eb24-1b5d7104ae6mr9907208c88.12.1796655356880; 
 Mon, 07 Dec 2026 06:55:56 -0800 (PST)
X-Received: by 2002:a05:701b:220f:b0:1b5:330f:6232 with SMTP id
 a92af1059eb24-1b5d7104ae6mr9907181c88.12.1796655356319; 
 Mon, 07 Dec 2026 06:55:56 -0800 (PST)
Received: from ani-lenovo.lan ([106.219.132.228])
 by smtp.googlemail.com with ESMTPSA id
 a92af1059eb24-1b5d642e254sm36750505c88.4.2026.12.07.06.55.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 06:55:55 -0800 (PST)
From: Ani Sinha <anisinha@redhat.com>
To: Gerd Hoffmann <kraxel@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>, Ani Sinha <anisinha@redhat.com>
Cc: bonzini@redhat.com,
	qemu-devel@nongnu.org
Subject: [PATCH 3/3] igvm: push the new cpu states into kvm after igvm
 processing for coco reset
Date: Mon,  7 Dec 2026 20:24:27 +0530
Message-ID: <20261207145431.51847-4-anisinha@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207145431.51847-1-anisinha@redhat.com>
References: <20261207145431.51847-1-anisinha@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=anisinha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Once the igvm file has been processed, QEMU has new cpu states for the guest.
For the confidential guest reset, these states were not getting pushed into
kvm. This is because, when qemu_system_reset() called
cpu_synchronize_all_post_init(), the guest state was already locked.
After processing the IGVM during confidential reset, the CPU states needs
to be pushed into KVM before finalizing the launch state. This change
fixes this.

CC: bonzini@redhat.com
Tested-by: Gerd Hoffmann <kraxel@redhat.com>
Signed-off-by: Ani Sinha <anisinha@redhat.com>
---
 backends/igvm-cfg.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/backends/igvm-cfg.c b/backends/igvm-cfg.c
index 653f79bef5..f6491b6d8c 100644
--- a/backends/igvm-cfg.c
+++ b/backends/igvm-cfg.c
@@ -14,7 +14,9 @@
 #include "system/igvm.h"
 #include "system/igvm-cfg.h"
 #include "system/igvm-internal.h"
+#include "system/cpus.h"
 #include "system/reset.h"
+#include "system/runstate.h"
 #include "qom/object_interfaces.h"
 #include "hw/core/qdev.h"
 #include "hw/core/boards.h"
@@ -68,6 +70,37 @@ static void igvm_reset_hold(Object *obj, ResetType type)
     /* cleanup existing memory regions first */
     qigvm_cleanup_memory(igvm);
     qigvm_process_file(igvm, ms, false, &error_fatal);
+
+    /*
+     * During confidential guest initialization,
+     * cpu_synchronize_all_post_init() is called from
+     * qemu_machine_creation_done() -> qdev_machine_creation_done().
+     * Thereafter, the same function qdev_machine_creation_done() calls
+     * qemu_system_reset() -> pc_machine_reset() -> qemu_devices_reset()
+     * which initiates a call to this reset function. Since the launch
+     * state of the system is still unlocked, qemu_system_reset() subsequently
+     * calls cpu_synchronize_all_post_reset() as this pushes the state of the
+     * vcpus as was defined in IGVM from QEMU to kvm. Subsequently,
+     * qmp_x_exit_preconfig() calls qmp_cont() -> vm_start() ->
+     * vm_prepare_start() -> vm_state_notify() -> sev_vm_state_change()
+     * -> launch_finish() which finalizes and locks-in the state.
+     * When confidential SEV-SNP guests are reset, launch_finish() is called
+     * from qemu_devices_reset() -> sev_handle_reset() in the reset exit stage
+     * (so after this current function is called). Therefore,
+     * cpu_synchronize_all_post_init() is not called from qemu_system_reset()
+     * later (cpus_are_resettable() is false). Hence, the CPU state as has
+     * been parsed by the IGVM loader is never pushed down to kvm.
+     * In order to fix this, we need to call cpu_synchronize_all_post_init()
+     * here when confidential guest state was rebuilt as a part of the reset
+     * process.
+     * For non-confidential guests, since the guest state is never locked,
+     * the force rebuilding of the state will cause qemu_system_reset() to call
+     * cpu_synchronize_all_post_init(). So there is no need to do anything
+     * additionally here.
+     */
+    if (ms->cgs && guest_state_was_rebuilt()) {
+        cpu_synchronize_all_post_init();
+    }
 }
 
 static void igvm_reset_exit(Object *obj, ResetType type)
-- 
2.56.0


