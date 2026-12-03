Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9084E606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=Xz7URAur
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZGIp-0002UJ-Dl; Thu, 03 Dec 2026 18:33:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xZGIm-0002Tp-5r
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 18:33:24 -0500
Received: from cyan.elm.relay.mailchannels.net ([23.83.212.47])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xZGIj-0004EI-Pe
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 18:33:23 -0500
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
 by relay.mailchannels.net (Postfix) with ESMTP id 16FC6629B7;
 Thu, 03 Dec 2026 23:33:20 +0000 (UTC)
Received: from pdx1-sub0-mail-a245.dreamhost.com
 (100-96-3-135.trex-nlb.outbound.svc.cluster.local [100.96.3.135])
 (Authenticated sender: dreamhost)
 by relay.mailchannels.net (Postfix) with ESMTPA id E983062AB3;
 Thu, 03 Dec 2026 23:33:19 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Broad-Supply: 3f4022fc1522eed7_1796340800053_307764784
X-MC-Loop-Signature: 1796340800053:3677412598
X-MC-Ingress-Time: 1796340800052
Received: from pdx1-sub0-mail-a245.dreamhost.com (pop.dreamhost.com
 [64.90.62.162]) (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
 by 100.96.3.135 (trex/8.0.2); Thu, 03 Dec 2026 23:33:20 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: dave@stgolabs.net)
 by pdx1-sub0-mail-a245.dreamhost.com (Postfix) with ESMTPSA id 4jgWCM2qNjz1056;
 Thu,  3 Dec 2026 15:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
 s=dreamhost; t=1796340799;
 bh=B65zxluK4VWux8xUnEA3PD7LEdgV4qgbpsznjZes8oo=;
 h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
 b=Xz7URAurg6fe/2Ur2QEUGSJUw53mTJdwPrl/f6qmq+Ph9Bmhoq54aEedcdQA2TIK+
 fhMdOJqXFbZB9lGT7Cur0WmeGiTcoPVo/GTcXuHAjX+RcIisAoZhoV+KDGOqvZOwMs
 spYtxu8+ABXMGLLdkogZFPROx9a8KB5EcdlTeolwmkjP5wp9dgmPtlfi/RhZkGvyA5
 W10kB2RAT2oD8p9ZKuHvDrHdE7MMhP6o4UcmQZYsj2gpOMYwXFcP/NxSpngSuyMUA+
 zI0U19axeL3f4JOPWXs8eJa+4lo2DK2WGEntx9gnOqHMXeGaJTccBkQwjkX7jvkE8g
 1yTPK/OBWon/A==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev, anisa.su@samsung.com, qemu-devel@nongnu.org,
 linux-cxl@vger.kernel.org, dave@stgolabs.net
Subject: [PATCH -qemu 1/2] hw/cxl: Add Populate Log and Get Log Capabilities
Date: Thu,  3 Dec 2026 15:32:53 -0800
Message-Id: <20261203233254.301767-2-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261203233254.301767-1-dave@stgolabs.net>
References: <20261203233254.301767-1-dave@stgolabs.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: softfail client-ip=23.83.212.47; envelope-from=dave@stgolabs.net;
 helo=cyan.elm.relay.mailchannels.net
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_SOFTFAIL=0.665 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Component State Dump Log, along with the two commands needed to
make use of it: Get Log Capabilities (0402h) and Populate Log (0404h).
The log has no Auto Populate trigger, cannot be cleared and does not
persist. The data is a fixed byte pattern, there being no state worth
dumping.

Populate Log runs in the background for four seconds and may be
aborted, which leaves the log empty. While it runs a Get Log at
offset 0 returns Retry Required, and a fetch sequence that was under
way is told the log changed with Interrupted. Populate Log returns
Invalid Input for the CEL, and Invalid Log for anything else.

Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 hw/cxl/cxl-mailbox-utils.c  | 194 ++++++++++++++++++++++++++++++++++--
 include/hw/cxl/cxl_device.h |  23 +++++
 2 files changed, 211 insertions(+), 6 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index f2dfdb9ca4eb..5ef099ab020f 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -84,6 +84,8 @@ enum {
     LOGS        = 0x04,
         #define GET_SUPPORTED 0x0
         #define GET_LOG       0x1
+        #define GET_LOG_CAPABILITIES 0x2
+        #define POPULATE_LOG  0x4
     FEATURES    = 0x05,
         #define GET_SUPPORTED 0x0
         #define GET_FEATURE   0x1
@@ -1150,6 +1152,53 @@ static const QemuUUID cel_uuid = {
                  0x96, 0xb1, 0x62, 0x3b, 0x3f, 0x17)
 };
 
+/* CXL r4.0 Section 8.2.10.5.2.3: Component State Dump Log */
+static const QemuUUID csdl_uuid = {
+    .data = UUID(0xb3fab4cf, 0x01b6, 0x4332, 0x94, 0x3e,
+                 0x5e, 0x99, 0x62, 0xf2, 0x35, 0x67)
+};
+
+/* Long enough to be seen running, and to be aborted at any point */
+#define CXL_CSDL_POPULATE_MS 4000UL
+
+/* CXL r4.0 Section 8.2.10.5.3: Table 8-269: Parameter Flags */
+#define CXL_LOG_CAP_CLEAR BIT(0)
+#define CXL_LOG_CAP_POPULATE BIT(1)
+#define CXL_LOG_CAP_AUTO_POPULATE BIT(2)
+#define CXL_LOG_CAP_PERSISTENT_COLD_RESET BIT(3)
+
+/*
+ * The Component State Dump Log shall support at least one population method,
+ * and the only one here is Populate Log.
+ */
+static bool cxl_cci_has_csdl(CXLCCI *cci)
+{
+    return cci->cxl_cmd_set[LOGS][POPULATE_LOG].handler != NULL;
+}
+
+static bool cxl_csdl_populating(CXLCCI *cci)
+{
+    return cci->bg.runtime > 0 &&
+           cci->bg.opcode == ((LOGS << 8) | POPULATE_LOG);
+}
+
+/* Returns false if the log is not supported by the CCI */
+static bool cxl_log_capabilities(CXLCCI *cci, const QemuUUID *uuid,
+                                 uint32_t *flags)
+{
+    if (qemu_uuid_is_equal(uuid, &cel_uuid)) {
+        *flags = 0;
+        return true;
+    }
+
+    if (cxl_cci_has_csdl(cci) && qemu_uuid_is_equal(uuid, &csdl_uuid)) {
+        *flags = CXL_LOG_CAP_POPULATE;
+        return true;
+    }
+
+    return false;
+}
+
 /* CXL r3.1 Section 8.2.9.5.1: Get Supported Logs (Opcode 0400h) */
 static CXLRetCode cmd_logs_get_supported(const struct cxl_cmd *cmd,
                                          uint8_t *payload_in,
@@ -1164,15 +1213,64 @@ static CXLRetCode cmd_logs_get_supported(const struct cxl_cmd *cmd,
         struct {
             QemuUUID uuid;
             uint32_t size;
-        } log_entries[1];
+        } QEMU_PACKED log_entries[];
     } QEMU_PACKED *supported_logs = (void *)payload_out;
-    QEMU_BUILD_BUG_ON(sizeof(*supported_logs) != 0x1c);
+    int n = 0;
+
+    QEMU_BUILD_BUG_ON(sizeof(*supported_logs) != 0x8);
+    QEMU_BUILD_BUG_ON(sizeof(supported_logs->log_entries[0]) != 0x14);
+
+    supported_logs->log_entries[n].uuid = cel_uuid;
+    supported_logs->log_entries[n].size = 4 * cci->cel_size;
+    n++;
+
+    if (cxl_cci_has_csdl(cci)) {
+        supported_logs->log_entries[n].uuid = csdl_uuid;
+        supported_logs->log_entries[n].size = sizeof(cci->csdl.log);
+        n++;
+    }
+
+    supported_logs->entries = n;
+
+    *len_out = sizeof(*supported_logs) +
+               n * sizeof(supported_logs->log_entries[0]);
+    return CXL_MBOX_SUCCESS;
+}
+
+/*
+ * CXL r4.0 Section 8.2.10.5.2.3: Component State Dump Log
+ *
+ * The log only changes through Populate Log, which leaves it empty until
+ * the background operation completes. A fetch sequence therefore always
+ * reads the log as it was at offset 0, or is told that it changed.
+ */
+static CXLRetCode cxl_get_csdl(CXLCCI *cci, uint32_t offset, uint32_t length,
+                               uint8_t *payload_out, size_t *len_out)
+{
+    QEMU_BUILD_BUG_ON(offsetof(CXLCompStateDumpLog, data) != 0x40);
+
+    if ((uint64_t)offset + length > sizeof(cci->csdl.log)) {
+        return CXL_MBOX_INVALID_INPUT;
+    }
+
+    if (offset == 0) {
+        if (cxl_csdl_populating(cci)) {
+            return CXL_MBOX_RETRY_REQUIRED;
+        }
+        cci->csdl.fetching = true;
+        cci->csdl.changed = false;
+    } else {
+        if (!cci->csdl.fetching) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+        if (cci->csdl.changed) {
+            return CXL_MBOX_INTERRUPTED;
+        }
+    }
 
-    supported_logs->entries = 1;
-    supported_logs->log_entries[0].uuid = cel_uuid;
-    supported_logs->log_entries[0].size = 4 * cci->cel_size;
+    *len_out = length;
+    memcpy(payload_out, (uint8_t *)&cci->csdl.log + offset, length);
 
-    *len_out = sizeof(*supported_logs);
     return CXL_MBOX_SUCCESS;
 }
 
@@ -1196,6 +1294,12 @@ static CXLRetCode cmd_logs_get_log(const struct cxl_cmd *cmd,
         return CXL_MBOX_INVALID_INPUT;
     }
 
+    if (cxl_cci_has_csdl(cci) &&
+        qemu_uuid_is_equal(&get_log->uuid, &csdl_uuid)) {
+        return cxl_get_csdl(cci, get_log->offset, get_log->length,
+                            payload_out, len_out);
+    }
+
     if (!qemu_uuid_is_equal(&get_log->uuid, &cel_uuid)) {
         return CXL_MBOX_INVALID_LOG;
     }
@@ -1223,6 +1327,74 @@ static CXLRetCode cmd_logs_get_log(const struct cxl_cmd *cmd,
     return CXL_MBOX_SUCCESS;
 }
 
+/* CXL r4.0 Section 8.2.10.5.3: Get Log Capabilities (Opcode 0402h) */
+static CXLRetCode cmd_logs_get_log_capabilities(const struct cxl_cmd *cmd,
+                                                uint8_t *payload_in,
+                                                size_t len_in,
+                                                uint8_t *payload_out,
+                                                size_t *len_out,
+                                                CXLCCI *cci)
+{
+    QemuUUID *uuid = (void *)payload_in;
+    uint32_t flags;
+
+    if (!cxl_log_capabilities(cci, uuid, &flags)) {
+        return CXL_MBOX_INVALID_LOG;
+    }
+
+    stl_le_p(payload_out, flags);
+    *len_out = sizeof(flags);
+
+    return CXL_MBOX_SUCCESS;
+}
+
+/* The log was cleared when the command was accepted */
+static void __do_populate_log(CXLCCI *cci)
+{
+    CXLDeviceState *cxl_dstate = &CXL_TYPE3(cci->d)->cxl_dstate;
+    CXLCompStateDumpLog *log = &cci->csdl.log;
+    int i;
+
+    stl_le_p(&log->data_len, sizeof(log->data));
+    stq_le_p(&log->timestamp, cxl_device_get_timestamp(cxl_dstate));
+    /* The data is vendor specific and its format is not indicated */
+    for (i = 0; i < sizeof(log->data); i++) {
+        log->data[i] = i;
+    }
+}
+
+/* CXL r4.0 Section 8.2.10.5.5: Populate Log (Opcode 0404h) */
+static CXLRetCode cmd_logs_populate_log(const struct cxl_cmd *cmd,
+                                        uint8_t *payload_in,
+                                        size_t len_in,
+                                        uint8_t *payload_out,
+                                        size_t *len_out,
+                                        CXLCCI *cci)
+{
+    QemuUUID *uuid = (void *)payload_in;
+    uint32_t flags;
+
+    if (!cxl_log_capabilities(cci, uuid, &flags)) {
+        return CXL_MBOX_INVALID_LOG;
+    }
+
+    if (!(flags & CXL_LOG_CAP_POPULATE)) {
+        return CXL_MBOX_INVALID_INPUT;
+    }
+
+    /*
+     * Only the Component State Dump Log gets here: any existing data is
+     * cleared before populating the new log contents.
+     */
+    memset(&cci->csdl.log, 0, sizeof(cci->csdl.log));
+    cci->csdl.changed = true;
+
+    cci->bg.runtime = CXL_CSDL_POPULATE_MS;
+    *len_out = 0;
+
+    return CXL_MBOX_BG_STARTED;
+}
+
 /* CXL r3.1 section 8.2.9.6: Features */
 /*
  * Get Supported Features output payload
@@ -4469,6 +4641,12 @@ static const struct cxl_cmd cxl_cmd_set[256][256] = {
     [LOGS][GET_SUPPORTED] = { "LOGS_GET_SUPPORTED", cmd_logs_get_supported,
                               0, 0 },
     [LOGS][GET_LOG] = { "LOGS_GET_LOG", cmd_logs_get_log, 0x18, 0 },
+    [LOGS][GET_LOG_CAPABILITIES] = { "LOGS_GET_LOG_CAPABILITIES",
+                                     cmd_logs_get_log_capabilities, 0x10, 0 },
+    [LOGS][POPULATE_LOG] = { "LOGS_POPULATE_LOG", cmd_logs_populate_log, 0x10,
+                             (CXL_MBOX_IMMEDIATE_LOG_CHANGE |
+                              CXL_MBOX_BACKGROUND_OPERATION |
+                              CXL_MBOX_BACKGROUND_OPERATION_ABORT)},
     [FEATURES][GET_SUPPORTED] = { "FEATURES_GET_SUPPORTED",
                                   cmd_features_get_supported, 0x8, 0 },
     [FEATURES][GET_FEATURE] = { "FEATURES_GET_FEATURE",
@@ -4699,6 +4877,9 @@ static void bg_timercb(void *opaque)
         case 0x0201: /* fw transfer */
             __do_firmware_xfer(cci);
             break;
+        case 0x0404: /* populate log */
+            __do_populate_log(cci);
+            break;
         case 0x4400: /* sanitize */
         {
             CXLType3Dev *ct3d = CXL_TYPE3(cci->d);
@@ -4795,6 +4976,7 @@ void cxl_init_cci(CXLCCI *cci, size_t payload_max)
                                  bg_timercb, cci);
     qemu_mutex_init(&cci->bg.lock);
 
+    memset(&cci->csdl, 0, sizeof(cci->csdl));
     memset(&cci->fw, 0, sizeof(cci->fw));
     cci->fw.active_slot = 1;
     cci->fw.slot[cci->fw.active_slot - 1] = true;
diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
index 608d05165a2b..2b8cebb87861 100644
--- a/include/hw/cxl/cxl_device.h
+++ b/include/hw/cxl/cxl_device.h
@@ -172,6 +172,20 @@ typedef struct CXLEventLog {
     QSIMPLEQ_HEAD(, CXLEvent) events;
 } CXLEventLog;
 
+/* CXL r4.0 Table 8-256: Component State Dump Log Format */
+#define CXL_CSDL_DATA_SIZE 0x100
+typedef struct CXLCompStateDumpLog {
+    uint32_t data_len;
+    uint8_t auto_populate_trigger_count;
+    uint8_t event_log;
+    uint16_t event_record_handle;
+    uint64_t timestamp;
+    QemuUUID format_uuid;
+    uint32_t flags;
+    uint8_t rsvd[0x1c];
+    uint8_t data[CXL_CSDL_DATA_SIZE];
+} QEMU_PACKED CXLCompStateDumpLog;
+
 typedef struct CXLCCI {
     struct cxl_cmd cxl_cmd_set[256][256];
     struct cel_log {
@@ -207,6 +221,15 @@ typedef struct CXLCCI {
         time_t last_partxfer;
     } fw;
 
+    /* Component State Dump Log */
+    struct {
+        CXLCompStateDumpLog log;
+        /* a Get Log at offset 0 succeeded, a fetch sequence can go on */
+        bool fetching;
+        /* the log changed since then */
+        bool changed;
+    } csdl;
+
     size_t payload_max;
     /* Pointer to device hosting the CCI */
     DeviceState *d;
-- 
2.39.5


