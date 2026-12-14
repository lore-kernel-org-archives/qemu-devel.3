Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF2A606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dupond.be header.i=@dupond.be header.a=rsa-sha256 header.s=dkim header.b=aA+HQeg7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd6p5-0004q3-FW; Mon, 14 Dec 2026 09:14:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jean-louis@dupond.be>)
 id 1xd6on-0004M1-38; Mon, 14 Dec 2026 09:14:21 -0500
Received: from apollo.dupie.be ([2001:bc8:3f2a:101::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jean-louis@dupond.be>)
 id 1xd6oj-00084C-B7; Mon, 14 Dec 2026 09:14:20 -0500
Received: from lt-jeanlouis (unknown
 [IPv6:2a02:a03f:faf8:2701:d5d4:b41a:3175:be85])
 by apollo.dupie.be (Postfix) with ESMTPSA id E596B1520F1E;
 Mon, 14 Dec 2026 15:14:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dupond.be; s=dkim;
 t=1797257654;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=8blbpZk4vUogo2b/uzaOKCEMgxQEO7dpdM7lPAumhNE=;
 b=aA+HQeg7mEooBYzp8Sp2pDSw4YdQR6+8YWZFt3DeLnTMLbyE4k1711JFf034OquXfV6icM
 pwG5PgTl6YCHiaTWyYYWojcJFvYOX/vNts1McpR8t3nfnpPuuc006xh/7kO0EwhLyrSYAR
 ct69+a9RqObpDE31n5MJyi0+mEvyKMhGr780z+hZpFF/caO9I79vFoStfOJRzEoa8uJThl
 vQgNtJnXrsmWiyQ9zWTb9LgRetZ5vdiNNF2PIJO/8812ItnOuThx0DBgNJWhfrzw5HanXI
 uajUgW2mPBg2cm1OaKtFRic87TX6PhbF1lNYF1kl1Cv30NMeuVnWkn/4aW9lGQ==
From: Jean-Louis Dupond <jean-louis@dupond.be>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, qemu-block@nongnu.org,
 Hanna Reitz <hreitz@redhat.com>, Fiona Ebner <f.ebner@proxmox.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Jean-Louis Dupond <jean-louis@dupond.be>
Subject: [PATCH v3 1/2] block: support measure for commit
Date: Mon, 14 Dec 2026 15:14:01 +0100
Message-ID: <20261214141402.481825-2-jean-louis@dupond.be>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214141402.481825-1-jean-louis@dupond.be>
References: <20261214141402.481825-1-jean-louis@dupond.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2001:bc8:3f2a:101::1;
 envelope-from=jean-louis@dupond.be; helo=apollo.dupie.be
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a new --commit-base BASE option to qemu-img measure to calculate
the size that BASE will occupy after the image is committed into it,
instead of the size of a standalone copy of the image. BASE has to be
part of the backing chain of the image. The output format is taken
from the format of the base image; an explicit -O option is only
accepted if it matches.

The measurement takes into account the discard-no-unref setting of
the base image: if enabled, discarded blocks in the layers above the
base will not free clusters in the base, but only mark them ZERO.

[1]: https://gitlab.com/qemu-project/qemu/-/issues/2369

Signed-off-by: Jean-Louis Dupond <jean-louis@dupond.be>
---
 block.c                          |  5 +-
 block/crypto.c                   |  1 +
 block/qcow2.c                    | 96 ++++++++++++++++++++++++++++----
 block/raw-format.c               |  2 +-
 docs/tools/qemu-img.rst          |  8 ++-
 include/block/block-io.h         |  3 +-
 include/block/block_int-common.h |  2 +-
 qemu-img-cmds.hx                 |  4 +-
 qemu-img.c                       | 53 ++++++++++++++++--
 tests/qemu-iotests/178.out.qcow2 |  6 +-
 tests/qemu-iotests/178.out.raw   |  6 +-
 11 files changed, 156 insertions(+), 30 deletions(-)

diff --git a/block.c b/block.c
index c3e7059556..ed11a933c8 100644
--- a/block.c
+++ b/block.c
@@ -6091,7 +6091,8 @@ int64_t coroutine_fn bdrv_co_get_allocated_file_size(BlockDriverState *bs)
  * If an error occurs the @errp pointer is set.
  */
 BlockMeasureInfo *bdrv_measure(BlockDriver *drv, QemuOpts *opts,
-                               BlockDriverState *in_bs, Error **errp)
+                               BlockDriverState *in_bs,
+                               BlockDriverState *base_bs, Error **errp)
 {
     IO_CODE();
     if (!drv->bdrv_measure) {
@@ -6100,7 +6101,7 @@ BlockMeasureInfo *bdrv_measure(BlockDriver *drv, QemuOpts *opts,
         return NULL;
     }
 
-    return drv->bdrv_measure(opts, in_bs, errp);
+    return drv->bdrv_measure(opts, in_bs, base_bs, errp);
 }
 
 /**
diff --git a/block/crypto.c b/block/crypto.c
index 8a34d92fde..9846c42524 100644
--- a/block/crypto.c
+++ b/block/crypto.c
@@ -635,6 +635,7 @@ block_crypto_co_getlength(BlockDriverState *bs)
 
 static BlockMeasureInfo *block_crypto_measure(QemuOpts *opts,
                                               BlockDriverState *in_bs,
+                                              BlockDriverState *base_bs,
                                               Error **errp)
 {
     g_autoptr(QCryptoBlockCreateOptions) create_opts = NULL;
diff --git a/block/qcow2.c b/block/qcow2.c
index 59cc93ba74..e32fce01e2 100644
--- a/block/qcow2.c
+++ b/block/qcow2.c
@@ -5238,7 +5238,7 @@ static coroutine_fn GRAPH_RDLOCK int qcow2_co_flush_to_os(BlockDriverState *bs)
 }
 
 static BlockMeasureInfo *qcow2_measure(QemuOpts *opts, BlockDriverState *in_bs,
-                                       Error **errp)
+                                       BlockDriverState *base_bs, Error **errp)
 {
     Error *local_err = NULL;
     BlockMeasureInfo *info;
@@ -5254,6 +5254,7 @@ static BlockMeasureInfo *qcow2_measure(QemuOpts *opts, BlockDriverState *in_bs,
     bool has_backing_file;
     bool has_luks;
     bool extended_l2;
+    bool base_discard_no_unref = false;
     size_t l2e_size;
 
     /* Parse image creation options */
@@ -5334,6 +5335,19 @@ static BlockMeasureInfo *qcow2_measure(QemuOpts *opts, BlockDriverState *in_bs,
             goto err;
         }
 
+        /*
+         * With --commit-base the base image is the target of the
+         * measurement, so its driver must be the same as the one
+         * performing the measurement. qemu-img checks this, so we can
+         * assert it here.
+         */
+        if (base_bs) {
+            BDRVQcow2State *base_s = base_bs->opaque;
+
+            assert(base_bs->drv == &bdrv_qcow2);
+            base_discard_no_unref = base_s->discard_no_unref;
+        }
+
         virtual_size = ROUND_UP(ssize, cluster_size);
 
         if (has_backing_file) {
@@ -5349,8 +5363,10 @@ static BlockMeasureInfo *qcow2_measure(QemuOpts *opts, BlockDriverState *in_bs,
 
             for (offset = 0; offset < ssize; offset += pnum) {
                 int ret;
+                int retp = 0;
+                bool count = false;
 
-                ret = bdrv_block_status_above(in_bs, NULL, offset,
+                ret = bdrv_block_status_above(in_bs, base_bs, offset,
                                               ssize - offset, &pnum, NULL,
                                               NULL);
                 if (ret < 0) {
@@ -5359,15 +5375,75 @@ static BlockMeasureInfo *qcow2_measure(QemuOpts *opts, BlockDriverState *in_bs,
                     goto err;
                 }
 
-                if (ret & BDRV_BLOCK_ZERO) {
+                if (ret & BDRV_BLOCK_ZERO && !base_bs) {
                     /* Skip zero regions (safe with no backing file) */
-                } else if ((ret & (BDRV_BLOCK_DATA | BDRV_BLOCK_ALLOCATED)) ==
-                           (BDRV_BLOCK_DATA | BDRV_BLOCK_ALLOCATED)) {
-                    /* Extend pnum to end of cluster for next iteration */
-                    pnum = ROUND_UP(offset + pnum, cluster_size) - offset;
-
-                    /* Count clusters we've seen */
-                    required += offset % cluster_size + pnum;
+                } else {
+                    /*
+                     * If there is a base image in the chain, query its
+                     * allocation status for this region so we can decide
+                     * whether the cluster survives a commit into the base.
+                     */
+                    if (base_bs) {
+                        int64_t pnum_base = 0;
+                        retp = bdrv_block_status(base_bs, offset,
+                                            ssize - offset, &pnum_base, NULL,
+                                            NULL);
+                        if (retp < 0) {
+                            error_setg_errno(&local_err, -retp,
+                                    "Unable to get block status of the base");
+                            goto err;
+                        }
+                        /*
+                         * If the base contiguous block is smaller,
+                         * use that pnum, so the next iteration starts with
+                         * the smallest offset.
+                         */
+                        if (pnum_base > 0 && pnum_base < pnum) {
+                            pnum = pnum_base;
+                        }
+                    }
+
+                    if (ret & BDRV_BLOCK_DATA) {
+                        /* The overlay has its own data here; it is written. */
+                        count = true;
+                    } else if (base_discard_no_unref) {
+                        /*
+                         * With discard-no-unref enabled on the base,
+                         * clusters allocated in the base keep their
+                         * reference when the overlay is committed
+                         * (discarded clusters are only marked zero), so
+                         * count every cluster that is still allocated in
+                         * the base, including zero clusters that keep
+                         * their allocation.  Encrypted clusters report
+                         * DATA without OFFSET_VALID, so test both flags.
+                         */
+                        count = (retp & (BDRV_BLOCK_DATA |
+                                         BDRV_BLOCK_OFFSET_VALID)) != 0;
+                    } else {
+                        /*
+                         * Without discard-no-unref, committing the overlay
+                         * frees the base clusters that the overlay zeroes
+                         * out, so exclude those.  Every other cluster that
+                         * occupies file space in the base is counted:
+                         * this includes zero clusters that keep their
+                         * allocation, but excludes zero clusters without
+                         * an allocation (which occupy no file space) as
+                         * well as unallocated clusters.  Encrypted clusters
+                         * report DATA without OFFSET_VALID, so test both
+                         * flags.
+                         */
+                        count = (retp & (BDRV_BLOCK_DATA |
+                                         BDRV_BLOCK_OFFSET_VALID)) &&
+                                !(ret & BDRV_BLOCK_ZERO);
+                    }
+
+                    if (count) {
+                        /* Extend pnum to end of cluster for next iteration */
+                        pnum = ROUND_UP(offset + pnum, cluster_size) - offset;
+
+                        /* Count clusters we've seen */
+                        required += offset % cluster_size + pnum;
+                    }
                 }
             }
         }
diff --git a/block/raw-format.c b/block/raw-format.c
index a57c2922d5..8efa86c8b0 100644
--- a/block/raw-format.c
+++ b/block/raw-format.c
@@ -369,7 +369,7 @@ raw_co_getlength(BlockDriverState *bs)
 }
 
 static BlockMeasureInfo *raw_measure(QemuOpts *opts, BlockDriverState *in_bs,
-                                     Error **errp)
+                                     BlockDriverState *base_bs, Error **errp)
 {
     BlockMeasureInfo *info;
     int64_t required;
diff --git a/docs/tools/qemu-img.rst b/docs/tools/qemu-img.rst
index b0c798b77a..7adf582893 100644
--- a/docs/tools/qemu-img.rst
+++ b/docs/tools/qemu-img.rst
@@ -632,7 +632,7 @@ Command description:
   For more information, consult ``include/block/block.h`` in QEMU's
   source code.
 
-.. option:: measure [--output=OFMT] [-O OUTPUT_FMT] [-o OPTIONS] [--size N | [--object OBJECTDEF] [--image-opts] [-f FMT] [-l SNAPSHOT_PARAM] FILENAME]
+.. option:: measure [--output=OFMT] [-O OUTPUT_FMT] [-o OPTIONS] [--size N | [--object OBJECTDEF] [--image-opts] [-f FMT] [-l SNAPSHOT_PARAM] [--commit-base BASE] FILENAME]
 
   Calculate the file size required for a new image.  This information
   can be used to size logical volumes or SAN LUNs appropriately for
@@ -649,6 +649,12 @@ Command description:
 
   A snapshot in an existing image can be specified using *SNAPSHOT_PARAM*.
 
+  If *BASE* is given, calculate the file size that *BASE* will occupy
+  after *FILENAME* is committed into it (i.e. the size of the merged
+  image), instead of the size of a standalone copy of *FILENAME*.
+  *BASE* has to be part of the backing chain of *FILENAME*, and the
+  output format is taken from the image format of *BASE*.
+
   The following fields are reported:
 
   ::
diff --git a/include/block/block-io.h b/include/block/block-io.h
index f671476f08..c52e3f4064 100644
--- a/include/block/block-io.h
+++ b/include/block/block-io.h
@@ -92,7 +92,8 @@ int64_t co_wrapper_bdrv_rdlock
 bdrv_get_allocated_file_size(BlockDriverState *bs);
 
 BlockMeasureInfo *bdrv_measure(BlockDriver *drv, QemuOpts *opts,
-                               BlockDriverState *in_bs, Error **errp);
+                               BlockDriverState *in_bs,
+                               BlockDriverState *base_bs, Error **errp);
 
 int coroutine_fn GRAPH_RDLOCK
 bdrv_co_delete_file(BlockDriverState *bs, Error **errp);
diff --git a/include/block/block_int-common.h b/include/block/block_int-common.h
index 0c7746a544..fa56c4d92d 100644
--- a/include/block/block_int-common.h
+++ b/include/block/block_int-common.h
@@ -732,7 +732,7 @@ struct BlockDriver {
         BlockDriverState *bs);
 
     BlockMeasureInfo *(*bdrv_measure)(QemuOpts *opts, BlockDriverState *in_bs,
-                                      Error **errp);
+                                      BlockDriverState *base_bs, Error **errp);
 
     int coroutine_fn GRAPH_RDLOCK_PTR (*bdrv_co_pwritev_compressed)(
         BlockDriverState *bs, int64_t offset, int64_t bytes,
diff --git a/qemu-img-cmds.hx b/qemu-img-cmds.hx
index 6bc8265cfb..347e76e1ab 100644
--- a/qemu-img-cmds.hx
+++ b/qemu-img-cmds.hx
@@ -78,9 +78,9 @@ SRST
 ERST
 
 DEF("measure", img_measure,
-"measure [--output=ofmt] [-O output_fmt] [-o options] [--size N | [--object objectdef] [--image-opts] [-f fmt] [-l snapshot_param] filename]")
+"measure [--output=ofmt] [-O output_fmt] [-o options] [--size N | [--object objectdef] [--image-opts] [-f fmt] [-l snapshot_param] [--commit-base base] filename]")
 SRST
-.. option:: measure [--output=OFMT] [-O OUTPUT_FMT] [-o OPTIONS] [--size N | [--object OBJECTDEF] [--image-opts] [-f FMT] [-l SNAPSHOT_PARAM] FILENAME]
+.. option:: measure [--output=OFMT] [-O OUTPUT_FMT] [-o OPTIONS] [--size N | [--object OBJECTDEF] [--image-opts] [-f FMT] [-l SNAPSHOT_PARAM] [--commit-base BASE] FILENAME]
 ERST
 
 DEF("snapshot", img_snapshot,
diff --git a/qemu-img.c b/qemu-img.c
index edf75e43ab..ffc68ad989 100644
--- a/qemu-img.c
+++ b/qemu-img.c
@@ -88,6 +88,7 @@ enum {
     OPTION_SKIP_BROKEN = 277,
     OPTION_LIMITS = 278,
     OPTION_REMOVE_ALL = 279,
+    OPTION_COMMIT_BASE = 280,
 };
 
 typedef enum OutputFormat {
@@ -5700,8 +5701,9 @@ static int img_measure(const img_cmd_t *ccmd, int argc, char **argv)
     BlockBackend *in_blk = NULL;
     BlockDriver *drv;
     const char *filename = NULL;
+    const char *base_filename = NULL;
     const char *fmt = NULL;
-    const char *out_fmt = "raw";
+    const char *out_fmt = NULL;
     char *options = NULL;
     char *snapshot_name = NULL;
     bool force_share = false;
@@ -5711,6 +5713,7 @@ static int img_measure(const img_cmd_t *ccmd, int argc, char **argv)
     QemuOptsList *create_opts = NULL;
     bool image_opts = false;
     int64_t img_size = -1;
+    BlockDriverState *base_bs = NULL;
     BlockMeasureInfo *info = NULL;
     Error *local_err = NULL;
     int ret = 1;
@@ -5723,6 +5726,7 @@ static int img_measure(const img_cmd_t *ccmd, int argc, char **argv)
         {"image-opts", no_argument, 0, OPTION_IMAGE_OPTS},
         {"source-image-opts", no_argument, 0, OPTION_IMAGE_OPTS}, /* img_convert */
         {"snapshot", required_argument, 0, 'l'},
+        {"commit-base", required_argument, 0, OPTION_COMMIT_BASE},
         {"target-format", required_argument, 0, 'O'},
         {"target-format-options", required_argument, 0, 'o'}, /* img_convert */
         {"options", required_argument, 0, 'o'},
@@ -5738,8 +5742,8 @@ static int img_measure(const img_cmd_t *ccmd, int argc, char **argv)
         switch (c) {
         case 'h':
             cmd_help(ccmd, "[-f FMT|--image-opts] [-l SNAPSHOT]\n"
-"       [-O TARGET_FMT] [-o TARGET_FMT_OPTS] [--output human|json]\n"
-"       [--object OBJDEF] (--size SIZE | FILE)\n"
+"       [--commit-base BASE] [-O TARGET_FMT] [-o TARGET_FMT_OPTS]\n"
+"       [--output human|json] [--object OBJDEF] (--size SIZE | FILE)\n"
 ,
 "  -f, --format\n"
 "     specify format of FILE explicitly (default: probing is used)\n"
@@ -5748,6 +5752,10 @@ static int img_measure(const img_cmd_t *ccmd, int argc, char **argv)
 "     instead of a file name (incompatible with --format)\n"
 "  -l, --snapshot SNAPSHOT\n"
 "     use this snapshot in FILE as source\n"
+"  --commit-base BASE\n"
+"     calculate the size that BASE will occupy after FILE is committed\n"
+"     into it, instead of the size of a standalone copy of FILE.\n"
+"     BASE has to be part of the backing chain of FILE.\n"
 "  -O, --target-format TARGET_FMT\n"
 "     desired target/output image format (default: raw)\n"
 "  -o TARGET_FMT_OPTS\n"
@@ -5785,6 +5793,9 @@ static int img_measure(const img_cmd_t *ccmd, int argc, char **argv)
                 snapshot_name = optarg;
             }
             break;
+        case OPTION_COMMIT_BASE:
+            base_filename = optarg;
+            break;
         case 'O':
             out_fmt = optarg;
             break;
@@ -5820,8 +5831,10 @@ static int img_measure(const img_cmd_t *ccmd, int argc, char **argv)
         filename = argv[optind];
     }
 
-    if (!filename && (image_opts || fmt || snapshot_name || sn_opts)) {
-        error_report("--image-opts, -f, and -l require a filename argument.");
+    if (!filename && (image_opts || fmt || snapshot_name || sn_opts ||
+                      base_filename)) {
+        error_report("--image-opts, -f, -l, and --commit-base require a "
+                     "filename argument.");
         goto out;
     }
     if (filename && img_size != -1) {
@@ -5840,6 +5853,29 @@ static int img_measure(const img_cmd_t *ccmd, int argc, char **argv)
             goto out;
         }
 
+        if (base_filename) {
+            base_bs = bdrv_find_backing_image(blk_bs(in_blk), base_filename);
+            if (!base_bs) {
+                error_report("Did not find '%s' in the backing chain of '%s'",
+                             base_filename, filename);
+                goto out;
+            }
+
+            /*
+             * The base image is the target of the commit, i.e. the
+             * image whose size is measured. Its format defines the
+             * measurement, so -O must not specify anything else.
+             */
+            if (out_fmt && strcmp(out_fmt, base_bs->drv->format_name)) {
+                error_report("--commit-base requires the output format to "
+                             "match the base image format ('%s'), but '%s' "
+                             "was specified",
+                             base_bs->drv->format_name, out_fmt);
+                goto out;
+            }
+            out_fmt = base_bs->drv->format_name;
+        }
+
         if (sn_opts) {
             bdrv_snapshot_load_tmp(blk_bs(in_blk),
                     qemu_opt_get(sn_opts, SNAPSHOT_OPT_ID),
@@ -5855,6 +5891,10 @@ static int img_measure(const img_cmd_t *ccmd, int argc, char **argv)
         }
     }
 
+    if (!out_fmt) {
+        out_fmt = "raw";
+    }
+
     drv = bdrv_find_format(out_fmt);
     if (!drv) {
         error_report("Unknown file format '%s'", out_fmt);
@@ -5880,7 +5920,8 @@ static int img_measure(const img_cmd_t *ccmd, int argc, char **argv)
         qemu_opt_set_number(opts, BLOCK_OPT_SIZE, img_size, &error_abort);
     }
 
-    info = bdrv_measure(drv, opts, in_blk ? blk_bs(in_blk) : NULL, &local_err);
+    info = bdrv_measure(drv, opts, in_blk ? blk_bs(in_blk) : NULL, base_bs,
+                        &local_err);
     if (local_err) {
         error_report_err(local_err);
         goto out;
diff --git a/tests/qemu-iotests/178.out.qcow2 b/tests/qemu-iotests/178.out.qcow2
index 61506b519f..9305e6dc69 100644
--- a/tests/qemu-iotests/178.out.qcow2
+++ b/tests/qemu-iotests/178.out.qcow2
@@ -6,9 +6,9 @@ qemu-img: Either --size N or one filename must be specified.
 qemu-img: --size N cannot be used together with a filename.
 qemu-img: At most one filename argument is allowed.
 qemu-img: Either --size N or one filename must be specified.
-qemu-img: --image-opts, -f, and -l require a filename argument.
-qemu-img: --image-opts, -f, and -l require a filename argument.
-qemu-img: --image-opts, -f, and -l require a filename argument.
+qemu-img: --image-opts, -f, -l, and --commit-base require a filename argument.
+qemu-img: --image-opts, -f, -l, and --commit-base require a filename argument.
+qemu-img: --image-opts, -f, -l, and --commit-base require a filename argument.
 qemu-img: Invalid option list: ,
 qemu-img: Invalid parameter 'snapshot.foo'
 qemu-img: Failed in parsing snapshot param 'snapshot.foo=bar'
diff --git a/tests/qemu-iotests/178.out.raw b/tests/qemu-iotests/178.out.raw
index 6d994a433a..b7558bfd87 100644
--- a/tests/qemu-iotests/178.out.raw
+++ b/tests/qemu-iotests/178.out.raw
@@ -6,9 +6,9 @@ qemu-img: Either --size N or one filename must be specified.
 qemu-img: --size N cannot be used together with a filename.
 qemu-img: At most one filename argument is allowed.
 qemu-img: Either --size N or one filename must be specified.
-qemu-img: --image-opts, -f, and -l require a filename argument.
-qemu-img: --image-opts, -f, and -l require a filename argument.
-qemu-img: --image-opts, -f, and -l require a filename argument.
+qemu-img: --image-opts, -f, -l, and --commit-base require a filename argument.
+qemu-img: --image-opts, -f, -l, and --commit-base require a filename argument.
+qemu-img: --image-opts, -f, -l, and --commit-base require a filename argument.
 qemu-img: Invalid option list: ,
 qemu-img: Invalid parameter 'snapshot.foo'
 qemu-img: Failed in parsing snapshot param 'snapshot.foo=bar'
-- 
2.56.1


