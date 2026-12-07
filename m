Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB135606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J8lngPTP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gQolh8FZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDU-0001rk-4X; Mon, 07 Dec 2026 14:17:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeDH-0001dQ-GK
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:28 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeDE-0007aH-OU
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671044;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=moStSN8qloSM1R9nZPGWi7yze64CZSZNYX7xrjHDcuw=;
 b=J8lngPTPA5MQZ+hoUIh1Fl+/zVz0xQ+KnGCF67hfvFiieeijmw3nun/dbfAZhrAJoBRsdi
 5ic1DnYBPpt4A+0bho1rXdyecT1MwKOVyN8F7TLyq4soxCitI8JQdSM5pVQCFBVFuc2p0g
 +fPE0MXyLooBVYLplA2zXxng83D41KI=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-20-UzGNfH8nMOCFl6-jPglxjA-1; Mon, 7 Dec 2026 19:17:20 +0000
X-MC-Unique: UzGNfH8nMOCFl6-jPglxjA-1
X-Mimecast-MFC-AGG-ID: UzGNfH8nMOCFl6-jPglxjA_1796671039
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94a7d3639f5so588967185a.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671039; x=1797275839; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=moStSN8qloSM1R9nZPGWi7yze64CZSZNYX7xrjHDcuw=;
 b=gQolh8FZw7z2UxsTj0RepnQF9nGWNwSuEnBbqG9a3VfO/nUofs4f9cXr6GNkKpPt+f
 /nZHYm6v9oqJu7sJKYlavjp9/vuxkTXFdb3T51xwRI8kT1xDk4g1Fg5xHu29b5ZK92UQ
 MTTKGqWfsw2BdrOCL/x5vQbewsEmykP4ALfFa/nyqPPxQ0WCkvh0ZWF0QE+Vn6GDNRnO
 DKGZNp+W0oTVb1tzF5qC9T/YvxJom42+68ILSgDX7OEopCBAcfSzW391CAikIAX6Gx/i
 EOO4BYI2/gGSmXjpyysxAJnCN6NAgQnzVxOztLAQRqq/SOCAK/QAFY2ONjW6fVRlZ3DG
 yh2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671039; x=1797275839;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=moStSN8qloSM1R9nZPGWi7yze64CZSZNYX7xrjHDcuw=;
 b=N/F5yahEvo9cUlSCeYebZV/kp5F3v6TEIMxd0RgKFAVL1f5QBwfWXlNwdWm0XIXVSN
 LSF3DHH1HuLn7wR9eE4DpBb0Q9GSku+CCuJRsj5ukMmba5GlsAw2/NxN+Ym3AjIcBcaQ
 BryHTERiTwpe87vZJxK2JRFtsUSam9xVHOGd89bC7XtF016wr2TqXIcSP25p4bwALIVd
 pcGVuJb8sVpQ72JjCK/KuKU3EripaTndlvWHVYpDpc0pUALHLOcBJCMXE/0r+OrZXv6f
 Hrat97cHEFlXyqiCARkxXz5B3OlHAcSsCHt5S0Fn3OLJq6/rkg6M8jCZ+LFWMFlnjjoV
 /pog==
X-Gm-Message-State: APuU4Z/5YL5/t60yNF6I+yZp7p4GeHG7dSSH1RTKLOPdRSHxcqhSGjKN
 EbqGlsJ5eo6j/XZl0jKPZ6YymYGoave/vkzwwqn1FSteiomBUKS5LoTHLruq+0Kn5sjBXHbuPuS
 10VnYzzWfWfuegvrPOH3imS6+FA3vARVeVADeF3zOKUqzrKAq9AER2mOLuetco46CkKewW02S5W
 WGnEShCzCJb/iVtwVGzWptMbbbVuXg2oxVYkuFAQ==
X-Gm-Gg: AZFdTZeGG2deXrqBp9ufZERKfWk3IJYDSkraUMNImL1X/vdMBxELGmhsqOn2Dnym08S
 qiw5yGHyK4Dwt5/HTS3PThZxzzTiwQB1s93MUq80cATQU+D8L0ixfyVN5Sj/if/wJy7l/1HBG7W
 qmg2toNbsVhLqVSmx3thPsDMpxfmlX5pUdQ9uBccOcaDW2Wjbs0/0eoT3z5UwzFpWdyuybqTeOw
 IRSmMQMzrxLjeQzL38eQFTdF9LeYidpQws+Xus+t0sxRb+2ZaZ+Gg14MDN5U59RS3c6iR35nfVG
 6IRwcRInAojuLw4GxJw4g3odJYvhlSZIV9/MXR/C/Wi3htKPB0TN9M+nLp6/L3I8HGc93TMkHRK
 TxyBDHmcGzuJiyKh7txH+6mE49ga0SuxtIn83pqaVgrzt
X-Received: by 2002:a05:620a:4725:b0:940:e34a:aead with SMTP id
 af79cd13be357-94a826908e9mr1768502985a.5.1796671039299; 
 Mon, 07 Dec 2026 11:17:19 -0800 (PST)
X-Received: by 2002:a05:620a:4725:b0:940:e34a:aead with SMTP id
 af79cd13be357-94a826908e9mr1768495185a.5.1796671038478; 
 Mon, 07 Dec 2026 11:17:18 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f52638csm1000719285a.43.2026.12.07.11.17.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:17:17 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 18/21] migration/handshake: Introduce v1 protocol
Date: Mon,  7 Dec 2026 14:16:41 -0500
Message-ID: <20261207191644.1521268-19-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207191644.1521268-1-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement handshake v1 on top of the message format: both sides exchange
the list of sub-features they support, settle on the subset, then run each
of them in turn.  Either side can remove some feature, or decide to fail
the migration if some feature is required instead.

 # Source sends its own list of features
 Send: { "type": "features-list",
         "contents": { "features": [ "feat1", "feat2", "feat3", ... ] } }

 # Dest responds with its preferred list of features
 Recv: { "type": "features-list",
         "contents": { "features": [ "feat1", "feat2", "feat4", ... ] } }
   (note: normally dest may not send feat4 at all if it notices src
    missing it.. but trying to give an example to demostrate the subset
    calculation..)

 # Source sends final list of features to use
 Send: { "type": "features-list",
         "contents": { "features": [ "feat1", "feat2" ] } }

 # Dest ack
 Recv: { "type": "ok" }

 (for each feature... do below)

 # Source starts handshake feature "feat1"
 Send: { "type": "feature-start", "contents": { "name": "feat1" } }

 # Dest ack
 Recv: { "type": "ok" }

 # (feature protocol happens... offered in feature handlers)

 # Source ends the handshake process of "feat1"
 Send: { "type": "feature-end", "contents": { "name": "feat1" } }

 # Dest ack
 Recv: { "type": "ok" }

 (after running all features...)

 # Source says, handshake all complete
 Send: { "type": "handshake-complete" }

 # Dest ack
 Recv: { "type": "ok" }

No sub-feature exists yet, so the list is always empty here.  The next
patch will implement the 1st (and required) feature, "channel-sync".  It's
required due to the fact that the handshake feature will change the channel
mgmt API, so it will not be compatible with the old.  Also, since the old
logic relies on both main+multifd channels ready to kickoff migration, it
means it won't work for handshake with only this patch applied: the channel
setup needs adjustment first.

One thing to mention is, we introduce concept of postcopy_recovery_enabled
for each feature.  When a feature selects it, it means the feature will
also be used during a postcopy resume.  Normal features should not need to
be done again during a resume but there're special cases (channel-sync).

To do a subset calculation of feature list, two new qlist helpers are
introduced.  Since they're not common enough (only operate on strings of a
qlist, ignoring the rest), maintain them in this file only rather than
qlist.c.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/handshake.h |   7 +
 migration/handshake.c | 477 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 484 insertions(+)

diff --git a/migration/handshake.h b/migration/handshake.h
index d6181e3191..d27b4ca1b6 100644
--- a/migration/handshake.h
+++ b/migration/handshake.h
@@ -8,6 +8,13 @@
 #ifndef MIGRATION_HANDSHAKE_H
 #define MIGRATION_HANDSHAKE_H
 
+#include "channel.h"
+
+typedef bool (*outgoing_handler)(MigrationState *s, QIOChannel *ioc,
+                                 Error **errp);
+typedef bool (*incoming_handler)(MigrationIncomingState *mis, QIOChannel *ioc,
+                                 Error **errp);
+
 /* Source QEMU entrance of handshake code, who drives the handshake */
 bool migration_handshake_outgoing(MigrationState *s, Error **errp);
 
diff --git a/migration/handshake.c b/migration/handshake.c
index fefffca798..adc5473e83 100644
--- a/migration/handshake.c
+++ b/migration/handshake.c
@@ -18,7 +18,9 @@
 #include "qobject/json-parser.h"
 #include "qobject/qjson.h"
 #include "qobject/qdict.h"
+#include "qobject/qlist.h"
 #include "qobject/qobject.h"
+#include "qobject/qstring.h"
 #include "trace.h"
 
 /* Magic for all messages to "eXchange MIGration" information, aka, handshake */
@@ -34,6 +36,26 @@ typedef struct {
     uint32_t len;
 } QEMU_PACKED MigHandshakeMsgHeader;
 
+typedef struct {
+    const char *name;
+    outgoing_handler outgoing_handler;
+    incoming_handler incoming_handler;
+    /*
+     * If this feature needs to happen during a postcopy recovery?
+     * In most cases, this should be no..
+     */
+    bool postcopy_recovery_enabled;
+    /* Internally used only, feature provider can ignore this */
+    bool incoming_enabled;
+} MigHandshakeFeature;
+
+static MigHandshakeFeature handshake_features[] = {
+    { 0 },
+};
+
+#define  HANDSHAKE_FEATURES_FOREACH(feature)  \
+    for (feature = handshake_features; feature->name; feature++)
+
 /*
  * Send one handshake message ({"type": TYPE, "contents": CONTENTS }).
  * When @contents==NULL, will skip the field.
@@ -207,6 +229,66 @@ static bool handshake_msg_recv(QIOChannel *ioc, const char **typep,
     return true;
 }
 
+/**
+ * qlist_str_contains(): Whether @qlist contains the string @str
+ *
+ * Entries that are not QString are ignored.  A NULL @qlist or @str
+ * contains nothing.  It doesn't care how many times a string entry will
+ * appear (once or multiple times).
+ */
+static bool qlist_str_contains(const QList *qlist, const char *str)
+{
+    QListEntry *entry;
+
+    if (!qlist || !str) {
+        return false;
+    }
+
+    QLIST_FOREACH_ENTRY(qlist, entry) {
+        QString *qstr = qobject_to(QString, qlist_entry_obj(entry));
+
+        if (qstr && strcmp(qstring_get_str(qstr), str) == 0) {
+            return true;
+        }
+    }
+
+    return false;
+}
+
+/**
+ * qlist_str_subset(): Intersection of the strings in @qlist1 and @qlist2
+ *
+ * Returns a new QList containing the strings found in both lists, with no
+ * duplications.  Entries that are not QString are ignored.
+ */
+static QList *qlist_str_subset(const QList *qlist1, const QList *qlist2)
+{
+    QList *result = qlist_new();
+    QListEntry *entry;
+
+    if (!qlist1 || !qlist2) {
+        return result;
+    }
+
+    QLIST_FOREACH_ENTRY(qlist1, entry) {
+        QString *qstr = qobject_to(QString, qlist_entry_obj(entry));
+        const char *val;
+
+        if (!qstr) {
+            continue;
+        }
+        val = qstring_get_str(qstr);
+
+        /* Check qlist2 and guard against duplicates in result */
+        if (qlist_str_contains(qlist2, val) &&
+            !qlist_str_contains(result, val)) {
+            qlist_append_str(result, val);
+        }
+    }
+
+    return result;
+}
+
 static bool handshake_ok_send(QIOChannel *ioc, Error **errp)
 {
     return handshake_msg_send(ioc, "ok", NULL, errp);
@@ -358,6 +440,218 @@ static bool migration_handshake_init_incoming(QIOChannel *ioc, Error **errp)
     return true;
 }
 
+static bool handshake_features_list_send(QIOChannel *ioc, QList *list,
+                                         Error **errp)
+{
+    g_autoptr(QDict) dict = qdict_new();
+
+    qdict_put_obj(dict, "features", qobject_ref(QOBJECT(list)));
+
+    if (!handshake_msg_send(ioc, "features-list", dict, errp)) {
+        return false;
+    }
+
+    return true;
+}
+
+static bool handshake_features_list_recv(QIOChannel *ioc, QList **listp,
+                                         Error **errp)
+{
+    g_autofree const char *type = NULL;
+    g_autoptr(QDict) dict = NULL;
+    QList *list;
+
+    if (!handshake_msg_recv(ioc, &type, &dict, errp)) {
+        return false;
+    }
+
+    if (strcmp(type, "features-list")) {
+        error_setg(errp, "Expected message 'features-list' (rather than '%s')",
+                   type);
+        return false;
+    }
+
+    if (!dict) {
+        error_setg(errp, "Expected 'features' for 'features-list' message");
+        return false;
+    }
+
+    list = qobject_to(QList, qdict_get(dict, "features"));
+    if (!list) {
+        error_setg(errp, "Missing 'features' in 'features-list' message");
+        return false;
+    }
+
+    if (listp) {
+        *listp = qobject_ref(list);
+    }
+
+    return true;
+}
+
+static MigHandshakeFeature *handshake_feature_get(const char *name)
+{
+    MigHandshakeFeature *feature;
+
+    HANDSHAKE_FEATURES_FOREACH(feature) {
+        if (!strcmp(feature->name, name)) {
+            return feature;
+        }
+    }
+
+    return NULL;
+}
+
+static bool
+handshake_feature_msg_send(QIOChannel *ioc, const char *type,
+                           const char *feat, Error **errp)
+{
+    g_autoptr(QDict) dict = qdict_new();
+
+    qdict_put_obj(dict, "name", QOBJECT(qstring_from_str(feat)));
+
+    if (!handshake_msg_send(ioc, type, dict, errp)) {
+        return false;
+    }
+
+    if (!handshake_ok_recv(ioc, errp)) {
+        return false;
+    }
+
+    return true;
+}
+
+/* Caller needs to g_free() the string when returned */
+static const char *
+handshake_feature_msg_recv(QIOChannel *ioc, const char *expected, Error **errp)
+{
+    g_autoptr(QDict) dict = NULL;
+    g_autofree const char *type = NULL;
+    const char *name;
+
+    if (!handshake_msg_recv(ioc, &type, &dict, errp)) {
+        return NULL;
+    }
+
+    if (strcmp(type, expected)) {
+        error_setg(errp, "Expected message '%s', got '%s' instead",
+                   expected, type);
+        return NULL;
+    }
+
+    if (!dict) {
+        error_setg(errp, "Expected 'name' for '%s' message", expected);
+        return NULL;
+    }
+
+    name = qdict_get_try_str(dict, "name");
+    if (!name) {
+        error_setg(errp, "No feature name found");
+        return NULL;
+    }
+
+    if (!handshake_feature_get(name)) {
+        error_setg(errp, "Feature '%s' unsupported", name);
+        return NULL;
+    }
+
+    if (!handshake_ok_send(ioc, errp)) {
+        return NULL;
+    }
+
+    return g_strdup(name);
+}
+
+static bool
+handshake_feature_outgoing(MigrationState *s, QIOChannel *ioc,
+                           const char *name, Error **errp)
+{
+    MigHandshakeFeature *feature = handshake_feature_get(name);
+
+    /*
+     * Since we're initiating the handshake, when reaching here, we must
+     * have verified the feature exists
+     */
+    assert(feature);
+
+    if (!handshake_feature_msg_send(ioc, "feature-start", name, errp)) {
+        return false;
+    }
+
+    if (!feature->outgoing_handler(s, ioc, errp)) {
+        return false;
+    }
+
+    if (!handshake_feature_msg_send(ioc, "feature-end", name, errp)) {
+        return false;
+    }
+
+    return true;
+}
+
+static bool
+handshake_feature_incoming(MigrationIncomingState *mis, QIOChannel *ioc,
+                           Error **errp)
+{
+    g_autofree const char *name = NULL;
+    g_autofree const char *name2 = NULL;
+    MigHandshakeFeature *feature;
+
+    name = handshake_feature_msg_recv(ioc, "feature-start", errp);
+    if (!name) {
+        return false;
+    }
+
+    feature = handshake_feature_get(name);
+    if (!feature) {
+        /*
+         * This shouldn't happen, but still be careful on incoming side
+         * because logically anything can happen
+         */
+        error_setg(errp, "Feature '%s' unsupported", name);
+        return false;
+    }
+
+    if (!feature->incoming_handler(mis, ioc, errp)) {
+        return false;
+    }
+
+    name2 = handshake_feature_msg_recv(ioc, "feature-end", errp);
+    if (!name2) {
+        return false;
+    }
+
+    if (strcmp(name, name2)) {
+        error_setg(errp, "Getting unpaired 'feature-end' (%s != %s)",
+                   name, name2);
+        return false;
+    }
+
+    return true;
+}
+
+/* Owner needs to free the QList* returned */
+static QList *handshake_features_list_get(void)
+{
+    MigHandshakeFeature *feature;
+    QList *qlist = qlist_new();
+
+    HANDSHAKE_FEATURES_FOREACH(feature) {
+        if (migration_in_postcopy()) {
+            /*
+             * Handshake only happens during postcopy recovery, only
+             * select the ones that are enabled for it.
+             */
+            if (!feature->postcopy_recovery_enabled) {
+                continue;
+            }
+        }
+        qlist_append_str(qlist, feature->name);
+    }
+
+    return qlist;
+}
+
 void migration_handshake_enable(void)
 {
     MigrationState *s = migrate_get_current();
@@ -368,6 +662,181 @@ void migration_handshake_enable(void)
     }
 }
 
+/*
+ * Implementation of handshake v1: exchange list of sub-features, and run
+ * each of them.  After both sides know features supported on each other,
+ * they can find the subset of features and enable them.  Either side can
+ * remove some feature, or decide to fail the migration if some feature is
+ * required instead.
+ *
+ * # Source sends its own list of features
+ * Send: { "type": "features-list",
+ *         "contents": { "features": [ "feat1", "feat2", "feat3", ... ] } }
+ *
+ * # Dest responds with its preferred list of features
+ * Recv: { "type": "features-list",
+ *         "contents": { "features": [ "feat1", "feat2", "feat4", ... ] } }
+ *
+ * # Source sends final list of features to use
+ * Send: { "type": "features-list",
+ *         "contents": { "features": [ "feat1", "feat2" ] } }
+ *
+ * # Dest ack
+ * Recv: { "type": "ok" }
+ *
+ * (for each feature... do below)
+ *
+ * # Source starts handshake feature "feat1"
+ * Send: { "type": "feature-start", "contents": { "name": "feat1" } }
+ *
+ * # Dest ack
+ * Recv: { "type": "ok" }
+ *
+ * # (feature protocol happens...)
+ *
+ * # Source ends the handshake process of "feat1"
+ * Send: { "type": "feature-end", "contents": { "name": "feat1" } }
+ *
+ * # Dest ack
+ * Recv: { "type": "ok" }
+ *
+ * (after running all features...)
+ *
+ * # Source says, handshake all complete
+ * Send: { "type": "handshake-complete" }
+ *
+ * # Dest ack
+ * Recv: { "type": "ok" }
+ */
+static bool migration_handshake_v1(MigrationState *s, QIOChannel *ioc,
+                                   Error **errp)
+{
+    g_autoptr(QList) src_list = handshake_features_list_get();
+    g_autoptr(QList) dst_list = NULL;
+    g_autoptr(QList) min_list = NULL;
+    QListEntry *entry;
+
+    if (!handshake_features_list_send(ioc, src_list, errp)) {
+        return false;
+    }
+
+    if (!handshake_features_list_recv(ioc, &dst_list, errp)) {
+        return false;
+    }
+
+    /*
+     * Normally, dest QEMU should have already removed unsupported
+     * features, but still.. do not trust it to happen.
+     */
+    min_list = qlist_str_subset(src_list, dst_list);
+    if (!handshake_features_list_send(ioc, min_list, errp)) {
+        return false;
+    }
+
+    if (!handshake_ok_recv(ioc, errp)) {
+        return false;
+    }
+
+    QLIST_FOREACH_ENTRY(min_list, entry) {
+        QString *qstr = qobject_to(QString, qlist_entry_obj(entry));
+
+        if (!handshake_feature_outgoing(s, ioc, qstring_get_str(qstr), errp)) {
+            return false;
+        }
+    }
+
+    if (!handshake_msg_send(ioc, "handshake-complete", NULL, errp)) {
+        return false;
+    }
+
+    if (!handshake_ok_recv(ioc, errp)) {
+        return false;
+    }
+
+    return true;
+}
+
+static bool migration_handshake_v1_incoming(MigrationIncomingState *mis,
+                                            QIOChannel *ioc, Error **errp)
+{
+    g_autoptr(QList) src_list = NULL;
+    g_autoptr(QList) dst_list = handshake_features_list_get();
+    g_autoptr(QList) min_list = NULL;
+    g_autoptr(QList) final_list = NULL;
+    g_autofree const char *type = NULL;
+    MigHandshakeFeature *feature;
+    uint32_t features = 0;
+    QListEntry *entry;
+
+    if (!handshake_features_list_recv(ioc, &src_list, errp)) {
+        return false;
+    }
+
+    /* Currently use the simplest protocol: enable subset of features */
+    min_list = qlist_str_subset(src_list, dst_list);
+    if (!handshake_features_list_send(ioc, min_list, errp)) {
+        return false;
+    }
+
+    if (!handshake_features_list_recv(ioc, &final_list, errp)) {
+        return false;
+    }
+
+    /* Disable all and enable one by one */
+    HANDSHAKE_FEATURES_FOREACH(feature) {
+        feature->incoming_enabled = false;
+    }
+
+    /* Verify we support all features in the final list */
+    QLIST_FOREACH_ENTRY(final_list, entry) {
+        QString *qstr = qobject_to(QString, qlist_entry_obj(entry));
+        const char *name = qstring_get_str(qstr);
+
+        feature = handshake_feature_get(name);
+        if (!feature) {
+            error_setg(errp, "Feature '%s' in final list isn't supported",
+                       name);
+            return false;
+        }
+
+        if (feature->incoming_enabled) {
+            error_setg(errp, "Duplicated feature '%s' in the list",
+                       feature->name);
+            return false;
+        }
+
+        feature->incoming_enabled = true;
+        features++;
+    }
+
+    /* Verified all features, ACK */
+    if (!handshake_ok_send(ioc, errp)) {
+        return false;
+    }
+
+    /* Source QEMU can drive the handshake features in any order */
+    while (features--) {
+        if (!handshake_feature_incoming(mis, ioc, errp)) {
+            return false;
+        }
+    }
+
+    if (!handshake_msg_recv(ioc, &type, NULL, errp)) {
+        return false;
+    }
+
+    if (strcmp(type, "handshake-complete")) {
+        error_setg(errp, "Expected 'handshake-complete', got '%s'", type);
+        return false;
+    }
+
+    if (!handshake_ok_send(ioc, errp)) {
+        return false;
+    }
+
+    return true;
+}
+
 bool migration_handshake_outgoing(MigrationState *s, Error **errp)
 {
     QIOChannel *ioc;
@@ -380,6 +849,10 @@ bool migration_handshake_outgoing(MigrationState *s, Error **errp)
         return false;
     }
 
+    if (!migration_handshake_v1(s, ioc, errp)) {
+        return false;
+    }
+
     return true;
 }
 
@@ -395,5 +868,9 @@ bool migration_handshake_incoming(MigrationIncomingState *mis, Error **errp)
         return false;
     }
 
+    if (!migration_handshake_v1_incoming(mis, ioc, errp)) {
+        return false;
+    }
+
     return true;
 }
-- 
2.56.0


