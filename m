Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8387A606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XuXReovy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jc/WQ5C2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfeaD-0003UN-8K; Mon, 21 Dec 2026 09:41:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leonardi@redhat.com>)
 id 1xfeaA-0003TA-A8
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:41:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leonardi@redhat.com>)
 id 1xfea8-0002B3-SA
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:41:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797864104;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=q4YshTc/w5WETTMW3JWp1pZZLDfLoc+sXXyOqiiWga0=;
 b=XuXReovyr1iXdYvnW0+QNizfxoVP2fKK3JEE4Eqg58DGWSZRVtr/DpaOawGdF7v6qGRsju
 h2GU5sVJVF/MKmlHdnA6ZXrc3pYLw5NmTtsuo1WqoCEsdgtkssX9APgzlnsoMaPAuOTd0Z
 Zxysen1zvIxrB6QiDq8v1RSCKYuimfY=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-662-Ywip9gPIPiSCils649DE4g-1; Mon, 21 Dec 2026 14:41:40 +0000
X-MC-Unique: Ywip9gPIPiSCils649DE4g-1
X-Mimecast-MFC-AGG-ID: Ywip9gPIPiSCils649DE4g_1797864099
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4efeee02543so446552f8f.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 06:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797864099; x=1798468899; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q4YshTc/w5WETTMW3JWp1pZZLDfLoc+sXXyOqiiWga0=;
 b=jc/WQ5C2Yiqve/SFfT3I0c/xpxmI9aaWtLcIStlXhWl+tAu59Ad3DSxsqphRAbuP7t
 aEx3xWmkI3HldnHTwjyerLXVzgccK7i732DuQbyBhEbq9d7mv0bJ4WTtAoO/8vsBxOZ6
 DFaaxVV02xqENlX92lYoRLgkoggD59k5G+ERne6bpdL+Q4WgzsLuXiTzRaz9vqD0hKkR
 AV//UQMnx3x8Y/ksegsFgoN7UH3nyR9Pa2X1bj2OcAPc5AsL/LbZgbrJ5/9D35RfqFcr
 KlYLcxn26pjNhAwrWBQMBwvAC2TzEL3RNZG/7MecbdTAS1dJferYk5k2KJR/nMkVlMyR
 ZE2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864099; x=1798468899;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q4YshTc/w5WETTMW3JWp1pZZLDfLoc+sXXyOqiiWga0=;
 b=Gud6/4Q1SZCqeM5eMZZJcH3+U9DNGtu+8hdSsO4ihvrQWNIhUWC6s96CTK5W7MBtty
 1nTls8sMz8rNTgZZx2HhxJbw7Y6pU1kbrKr9J6rukpU462YJG/yjklVrYtN991+vw0lH
 FRGWBoiBOQIA4nGwfsy06b8kBmZG1otN2+TJyBtT3XKjqb5H6EEE9oXHw53E8yYBHtQ0
 fgSAHhqG/6hhtdnow6d3EGBdgCewUBkgQ6bWREHptl7Dlg0bdz6bOzZ5nIbRZgiIbmJt
 nyLND001BcmbAm1hRzbumTroo9QeRGELziJt9qMaIrdxIxpggLHwWcUul+quAPjIbl28
 4y3w==
X-Gm-Message-State: AB4q+uEN8QGlgBzm8LoE5t7UWgA29ACbIC2B3uFh/q/ZeO1IWcHEqsPD
 dUF0flpivtuPfCR3oIfkpaGXoPjNnc05vFsDFY3b7S7PrNcS6OuiNf+hJd6v0B4KkfYX2TjV/eP
 SlbzN1AXQrdsYXupDOdC8AgN0J4hk6i7ZqRu86wWrdilbyN47MFJgKO7MsIbx2F3d
X-Gm-Gg: AZFdTZd4Hy6BErzLaurwV2vQz6aCvrBJbloYFr/8IoBgzjWIKYuSYj0KKPn9/N3U+d1
 bS9WmcfVhti/D0tHOpvphRG7yRxlcbW4dcqeBgWJDmxV54/1L9njVH2zTR2PlpWCHHUL7DJlr7u
 lhD0L5/vQAucPoPSD2iW4e2V5QFLp6AaTLG93UAlZsUYRF7ZN61AlXX0nPCKyUVgWfh/Nb2Ig0J
 hgcjN6z2GyegFcPz+lPTfDuy2wxtBempajIvZV10LWYfhUvKkLF9eZiMuYzGW9Li3eTNyIgZidh
 sZ1/cj49juziWba6DTNupQgh9bqgVTvMk/30FK51ScxJRDEwa4c66TtpWgE8kPL3vKE07jq7yI8
 oexGUxCKzvR3LqLZx2AwlkqtyWkBkpxSbzhCE0Zq8XdHnit4SLh+s8zH+/DIDKITXeEylAlboQX
 jYXHCkqZwHQRJe7/0ECSkTizt9WNSe4eA7YZg5dfga5dSakRMbt2CS
X-Received: by 2002:a05:6000:451a:20b0:4a2:ee0f:4fa3 with SMTP id
 ffacd0b85a97d-4eede9a0cf7mr9523349f8f.8.1797864098950; 
 Mon, 21 Dec 2026 06:41:38 -0800 (PST)
X-Received: by 2002:a05:6000:451a:20b0:4a2:ee0f:4fa3 with SMTP id
 ffacd0b85a97d-4eede9a0cf7mr9523317f8f.8.1797864098626; 
 Mon, 21 Dec 2026 06:41:38 -0800 (PST)
Received: from lleonard-thinkpadx1carbongen13.rmtit.csb ([176.206.11.90])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efdad7d8bcsm7292055f8f.32.2026.12.21.06.41.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:41:38 -0800 (PST)
From: Luigi Leonardi <leonardi@redhat.com>
Date: Mon, 21 Dec 2026 15:41:34 +0100
Subject: [PATCH 2/2] igvm: free buffer in error path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-igvm_leaks-v1-2-8602fee567ad@redhat.com>
References: <20261221-igvm_leaks-v1-0-8602fee567ad@redhat.com>
In-Reply-To: <20261221-igvm_leaks-v1-0-8602fee567ad@redhat.com>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Gerd Hoffmann <kraxel@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, Ani Sinha <anisinha@redhat.com>, 
 Luigi Leonardi <leonardi@redhat.com>
X-Mailer: b4 0.14.3
Received-SPF: pass client-ip=170.10.133.124; envelope-from=leonardi@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qigvm_process_mem_region() calls igvm_get_header_data() which allocates a
buffer. According to the libigvm documentation, the buffer is valid until it
is freed by the caller or by igvm_free() when the VM is destroyed.
One error path is missing a free, therefore this buffer won't be freed
until the VM is destroyed, causing a memory leak.

Fixes: c1d466d267cf ("backends/igvm: Add IGVM loader and configuration")
Signed-off-by: Luigi Leonardi <leonardi@redhat.com>
---
 backends/igvm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/backends/igvm.c b/backends/igvm.c
index 8796881e9a..f7eb145cf2 100644
--- a/backends/igvm.c
+++ b/backends/igvm.c
@@ -421,6 +421,7 @@ static int qigvm_process_mem_region(QIgvm *ctx, unsigned start_index,
                            "IGVM file contains page data with invalid size for "
                            "directive with index %d",
                            page_index + start_index);
+                igvm_free_buffer(ctx->cfg->file, data_handle);
                 return -1;
             }
             data = igvm_get_buffer(ctx->cfg->file, data_handle);

-- 
2.56.1


