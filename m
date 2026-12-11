Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF28606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T4Xea0Bw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAFs-0004CC-EF; Fri, 11 Dec 2026 18:42:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFp-0004BH-Sw
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:21 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAFg-0005T5-A4
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:17 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so963183a91.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032530; x=1797637330; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gYnaKom8Uy34dzSFYhrOZZxHuZ8Mj38byaep/B9CyFw=;
 b=T4Xea0BwNG0VBpOkM/VZyFTq6DDtKMp1U9dmg1Pv60oNOEvheuCVqzu17hDNqJ3Lij
 h0ZsPzv0xTCI9oVEtByRJcIsfd13nW6+3odxg8f5ch34IKqjX/tXtaaOawtTro/Cjf1I
 99hPh+5g2/YUFwHSPywimCEOEc+neDMgsyEsEwr4O/ALXnh+aj80zzw38dyR4rtKImpf
 aKJixI6w0BZpsgesZ1+tc8ozHbTNxLf6fa+oAdu8X2Y/HnXQqqfdeRLIj4Rh+mB4avLx
 QxFCTCCH1Ddxro/hTpPwiftLPnMRAS5opQrXzWWlHj2kQUemilT+PHMImVB+zPUFFIBD
 SzCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032530; x=1797637330;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=gYnaKom8Uy34dzSFYhrOZZxHuZ8Mj38byaep/B9CyFw=;
 b=ekx0/A/n5RxwJGt7/cmox0I4p8oQgTvpvh7w4IKPaI3Daih82rhsi7bIVFCCWhtAAQ
 Q+pIsxIXHomXuE/39NzIrZxoyFG+wrl2khglNnKqug84SXfmj42ANBE8D3Sn3INNlSem
 jwjYVi/zgujtxzEKvza3OxRep/xOS29PoapJBchu3iNE5CQKF9aNvpvgM6KFPuwEdrPx
 nTtzDmbBgEfHcKMS8Uzk1qqjTWt/u0l5KTylu08pBJktuucMb8pDPvYOLnygD+yPxCyk
 KZta3xCCt7znQmm42tXJL90GGMCmeFhEzYBL3rqmDTe7Nr8a3sR6X4ogW4C3mQAmw+By
 9fJw==
X-Gm-Message-State: AB4q+uFyJFMTnSjZ94F6D/mm0CkndgeSf82o8EHSM9oTbyYXo9iEUZHp
 AK382eQxfFtdqibf+77tMr9tTCbi+VI1OjywJH6mZ7beuzFzvVa+DdOvlnUCERrrdZcnJKOBHpA
 s3U8G
X-Gm-Gg: AZFdTZc8raYsIYYROJ0H+i93ukDYCooDpkJftK0GX76NTEiFyHSaDadlKjiAQG6Q8dP
 FUxPQwekf2RAWojbe0bJu59XNa+pzC9+F4SB/XiT6bW+UTPiUNHqrveqON9RvV+i/WOQ4u2Y2TB
 o+l57gtR7I139pr8nqSjs2wLX5PkRe2raCY1Hu3/TiTQ77Qng7s3HnnJhROUlsH+/lWYW+OYWNH
 H3IK/F5Iu+7Iv/DMYYmcM15R0dgPi6c2fSwSL3+5bCA18QjYLIKcWsEVCQiOzngUbwSospwX7W3
 zF8uorbJf+YarLg/gnPFO2fKEjTikbRXdwNcL3OKdQgMMCdDAGtR0ThBIQlJ9YL3gnxzWYiBAFH
 E7bsq1P8WWmqwb0Ytiipb+HqVXvbFDvM7Ec3J/A/QoUTvCIus6JDalUH/SWdWR/9eTFuI0Eeqao
 H7Z+Yau7Jt94jb6K6xvCCSOM6ss1BoAHqHI4sYIpPnSbEOFO4wH26/VMBPDgMCOg2GouKeyzLL0
 GvPk/ayna6T7tFS7wlIPFTAGsxvRMKySYtQ8KiFCdm55i6GPeVoYv4HU/2TemWLsTd5OtUdiDEs
 2CwarwDZY9aN6Q6XQgYQtUDxSpaJnzm4tFz0I02YTpddt2Rkvb0C6w/5vEfG478XFK6oijLA
X-Received: by 2002:a17:90b:4d84:b0:3ab:a3ee:33ad with SMTP id
 98e67ed59e1d1-3b8e05bf148mr144824a91.22.1797032530146; 
 Fri, 11 Dec 2026 15:42:10 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.08
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:09 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 01/51] util/interval-tree: Introduce
 interval_tree_free_nodes
Date: Sat, 12 Dec 2026 10:41:12 +1100
Message-ID: <20261211234202.2345016-2-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102e.google.com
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

Provide a general-purpose release-all-nodes operation, that allows
for the IntervalTreeNode to be embeded within a larger structure.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/qemu/interval-tree.h | 11 +++++++++++
 common-user/selfmap.c        | 13 +------------
 util/interval-tree.c         | 20 ++++++++++++++++++++
 3 files changed, 32 insertions(+), 12 deletions(-)

diff --git a/include/qemu/interval-tree.h b/include/qemu/interval-tree.h
index 25006debe8..d90ea6d17f 100644
--- a/include/qemu/interval-tree.h
+++ b/include/qemu/interval-tree.h
@@ -96,4 +96,15 @@ IntervalTreeNode *interval_tree_iter_first(IntervalTreeRoot *root,
 IntervalTreeNode *interval_tree_iter_next(IntervalTreeNode *node,
                                           uint64_t start, uint64_t last);
 
+/**
+ * interval_tree_free_nodes:
+ * @root: root of the tree
+ * @it_offset: offset from outermost type to IntervalTreeNode
+ *
+ * Free, via g_free, all nodes under @root.  IntervalTreeNode may
+ * not be the true type of the nodes allocated; @it_offset gives
+ * the offset from the outermost type to the IntervalTreeNode member.
+ */
+void interval_tree_free_nodes(IntervalTreeRoot *root, size_t it_offset);
+
 #endif /* QEMU_INTERVAL_TREE_H */
diff --git a/common-user/selfmap.c b/common-user/selfmap.c
index 139dae15e8..1c65f5880a 100644
--- a/common-user/selfmap.c
+++ b/common-user/selfmap.c
@@ -134,23 +134,12 @@ IntervalTreeRoot *read_self_maps(void)
  * @root: an interval tree
  *
  * Free a tree of MapInfo structures.
- * Since we allocated each MapInfo in one chunk, we need not consider the
- * contents and can simply free each RBNode.
  */
 
-static void free_rbnode(RBNode *n)
-{
-    if (n) {
-        free_rbnode(n->rb_left);
-        free_rbnode(n->rb_right);
-        g_free(n);
-    }
-}
-
 void free_self_maps(IntervalTreeRoot *root)
 {
     if (root) {
-        free_rbnode(root->rb_root.rb_node);
+        interval_tree_free_nodes(root, offsetof(MapInfo, itree));
         g_free(root);
     }
 }
diff --git a/util/interval-tree.c b/util/interval-tree.c
index 53465182e6..663d3ec222 100644
--- a/util/interval-tree.c
+++ b/util/interval-tree.c
@@ -639,6 +639,16 @@ static void rb_erase_augmented_cached(RBNode *node, RBRootLeftCached *root,
     rb_erase_augmented(node, &root->rb_root, augment);
 }
 
+static void rb_node_free(RBNode *rb, size_t rb_offset)
+{
+    if (rb->rb_left) {
+        rb_node_free(rb->rb_left, rb_offset);
+    }
+    if (rb->rb_right) {
+        rb_node_free(rb->rb_right, rb_offset);
+    }
+    g_free((void *)rb - rb_offset);
+}
 
 /*
  * Interval trees.
@@ -870,6 +880,16 @@ IntervalTreeNode *interval_tree_iter_next(IntervalTreeNode *node,
     }
 }
 
+void interval_tree_free_nodes(IntervalTreeRoot *root, size_t it_offset)
+{
+    if (root && root->rb_root.rb_node) {
+        rb_node_free(root->rb_root.rb_node,
+                     it_offset + offsetof(IntervalTreeNode, rb));
+        root->rb_root.rb_node = NULL;
+        root->rb_leftmost = NULL;
+    }
+}
+
 /* Occasionally useful for calling from within the debugger. */
 #if 0
 static void debug_interval_tree_int(IntervalTreeNode *node,
-- 
2.53.0


