Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DE0606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Na4HEIqj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkb-00033d-UK; Mon, 21 Dec 2026 06:40:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkW-0002va-AY
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:17 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkQ-0008KS-Mi
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853210;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=owDWrfqpDtc1wRHgNq4L+TG3dlSGJZ2XYAXr8f/+VHc=;
 b=Na4HEIqjVOAjnxIye+rKJQ6TfKe2jugADylDZb56OtOMIJF8uH8OHeoMADjCqYbhF9Kh99
 +e0H23j337M9c/GqYCE9fL1JLo20ACuYQ+KuUU+APirYHmMfi4AQ7l3VNeOjsq+mo4r9FN
 7lJBspokZSCfvyI+t4rmFE4MJ84kSwo=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-452-GtjQPzSVORyNTyrRBGWzXQ-1; Mon,
 21 Dec 2026 11:40:08 +0000
X-MC-Unique: GtjQPzSVORyNTyrRBGWzXQ-1
X-Mimecast-MFC-AGG-ID: GtjQPzSVORyNTyrRBGWzXQ_1797853207
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2C72E195608D
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:07 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6ACA7180197E; Mon, 21 Dec 2026 11:40:06 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 17/27] tests/qtest: use QAPI MachineInfoList directly
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-18-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-18-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315051.2414377.4488174103996868933.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=7120;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=KcmrrIyFBkkBp0nhXlsXjQbTP8m+0IU8+8g2OnqJv8U=;
 b=kA0DAAoB2ujhCXWWnOUByyZiAGspD+LIHIHKE0vv+zDFiRYgnAh+ArTRJBc/WQumUna3qDeKZ
 YkCMwQAAQoAHRYhBIepvZM/h8YG0nb2Ldro4Ql1lpzlBQJrKQ/iAAoJENro4Ql1lpzlH2YP/0MU
 matguT0oWDUNwwNyqrBzhagnb9744/YufohCHJXv+wKWXHh27hzoFVce+3ZfZVpDZHbvAChurrC
 YNC3HNfNx0q85028/FXv3E6OllPyQV97J5L5iJxjx76VZghHAXAcb3G6xxsBGUhPjGVQmossQKH
 oOy/qWmooKiztw81WAqOX5/u3WeNIqmWeB5JGbxOPnyTnZ7NCbwJ45Wefjo09tLEsq7+ZBFQDMd
 ilhO05h85dTQNvsPnY/98sPolcAxxkCErtvPAJZ4eOkdKPKQqmQY9Sx3e+R21LyG5dXqpRyYoIe
 8qnWD8ZndShK905CA3+jGJ9MgLJ2auJB/ziTFP4ttMGhcPC56EpyyxhuE0G6lIj44FzkUziQkO5
 STBd2RjSml2v8B5eVO5mNnHpBVDp7vER4JyrmP3YWlijOydK9uFO0BWjo26YMKy33RzGUeTD/hS
 HdOqoLsQ+AM4d8O2xjbgC4wuvhjqm6JblgIeElL2NXD5gpy0K9s1rm6X3vjm2xwxgMUkS6g+9wN
 NcW0JU11iOVtpC+ckzg19yxE1rCfRXmZr9/CXXyjp3PT2grloPhVqkjStEV1RFyI10WW56WieRD
 lphebpgG/Rl+PrRU+ia3JqxQWcM5zhog1VZ1HBWG0OpGfrgPoJSBXf391jn3vO5694/izmG9gnm
 RQDDs
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The qtest_get_machines method invents a custom struct for returning
> data from 'query-machines', which throws away most information and
> needs custom parsing of the response. Use the QAPI MachineInfoList
> struct directly and rely on the standard visitor to parse it.
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> Message-ID: <20261218111704.1516266-18-berrange@redhat.com>
> ---
>  tests/qtest/libqtest.c | 116 ++++++++++++++---------------------------
>  1 file changed, 39 insertions(+), 77 deletions(-)
>
> diff --git a/tests/qtest/libqtest.c b/tests/qtest/libqtest.c
> index c6ee2b9c457b..2b3c0d9a2b9f 100644
> --- a/tests/qtest/libqtest.c
> +++ b/tests/qtest/libqtest.c
> @@ -35,6 +35,10 @@
>  #include "qobject/qlist.h"
>  #include "qobject/qstring.h"
>  #include "qobject/qbool.h"
> +#include "qapi/error.h"
> +#include "qapi/qapi-visit-machine.h"
> +#include "qapi/qobject-input-visitor.h"
> +#include "qapi/qapi-types-machine.h"
>  
>  #define ACCEPT_TIMEOUT_MS 250
>  #define ACCEPT_RETRIES (4 * 50)
> @@ -2006,45 +2010,25 @@ static bool qtest_is_old_versioned_machine(const char *mname)
>      return res;
>  }
>  
> -struct MachInfo {
> -    char *name;
> -    char *alias;
> -};
> -
>  struct CpuModel {
>      char *name;
>      char *alias_of;
>      bool deprecated;
>  };
>  
> -static void qtest_free_machine_list(struct MachInfo *machines)
> -{
> -    if (machines) {
> -        for (int i = 0; machines[i].name != NULL; i++) {
> -            g_free(machines[i].name);
> -            g_free(machines[i].alias);
> -        }
> -
> -        g_free(machines);
> -    }
> -}
> -
>  /*
>   * Returns an array with pointers to the available machine names.
>   * The terminating entry has the name set to NULL.
>   */
> -static struct MachInfo *qtest_get_machines(const char *var)
> +static struct MachineInfoList *qtest_get_machines(const char *var)
>  {
> -    static struct MachInfo *machines;
> +    static struct MachineInfoList *machines;
>      static char *qemu_bin;
>      const char *new_qemu_bin;
> -    QDict *response, *minfo;
> -    QList *list;
> -    const QListEntry *p;
> -    QObject *qobj;
> -    QString *qstr;
> +    QDict *response;
> +    QObject *list;
>      QTestState *qts;
> -    int idx;
> +    Visitor *v;
>  
>      new_qemu_bin = qtest_qemu_binary(var);
>      if (g_strcmp0(qemu_bin, new_qemu_bin)) {
> @@ -2052,7 +2036,7 @@ static struct MachInfo *qtest_get_machines(const char *var)
>          qemu_bin = g_strdup(new_qemu_bin);
>  
>          /* new qemu, clear the cache */
> -        qtest_free_machine_list(machines);
> +        qapi_free_MachineInfoList(machines);
>          machines = NULL;
>      }
>  
> @@ -2065,37 +2049,18 @@ static struct MachInfo *qtest_get_machines(const char *var)
>      qts = qtest_init_ext(var, "-machine none", NULL, true);
>      response = qtest_qmp(qts, "{ 'execute': 'query-machines' }");
>      g_assert(response);
> -    list = qdict_get_qlist(response, "return");
> +    list = qdict_get(response, "return");
>      g_assert(list);
>  
> -    machines = g_new(struct MachInfo, qlist_size(list) + 1);
> -
> -    for (p = qlist_first(list), idx = 0; p; p = qlist_next(p), idx++) {
> -        minfo = qobject_to(QDict, qlist_entry_obj(p));
> -        g_assert(minfo);
> -
> -        qobj = qdict_get(minfo, "name");
> -        g_assert(qobj);
> -        qstr = qobject_to(QString, qobj);
> -        g_assert(qstr);
> -        machines[idx].name = g_strdup(qstring_get_str(qstr));
> -
> -        qobj = qdict_get(minfo, "alias");
> -        if (qobj) {                               /* The alias is optional */
> -            qstr = qobject_to(QString, qobj);
> -            g_assert(qstr);
> -            machines[idx].alias = g_strdup(qstring_get_str(qstr));
> -        } else {
> -            machines[idx].alias = NULL;
> -        }
> -    }
> +    v = qobject_input_visitor_new(list);
> +    visit_type_MachineInfoList(v, NULL, &machines, &error_abort);
> +    visit_free(v);
>  
>      qtest_quit(qts);
>      qobject_unref(response);
>  
>      silence_spawn_log = false;
>  
> -    memset(&machines[idx], 0, sizeof(struct MachInfo)); /* Terminating entry */
>      return machines;
>  }
>  
> @@ -2178,54 +2143,51 @@ bool qtest_has_cpu_model(const char *cpu)
>  void qtest_cb_for_every_machine(void (*cb)(const char *machine),
>                                  bool skip_old_versioned)
>  {
> -    struct MachInfo *machines;
> -    int i;
> +    MachineInfoList *machines = qtest_get_machines(NULL);
> +    MachineInfoList *entry;
>  
> -    machines = qtest_get_machines(NULL);
> -
> -    for (i = 0; machines[i].name != NULL; i++) {
> +    for (entry = machines; entry != NULL; entry = entry->next) {
> +        MachineInfo *machine = entry->value;
>          /* Ignore machines that cannot be used for qtests */
> -        if (!strncmp("xenfv", machines[i].name, 5) ||
> -            g_str_equal("xenpv", machines[i].name) ||
> -            g_str_equal("xenpvh", machines[i].name) ||
> -            g_str_equal("vmapple", machines[i].name) ||
> -            g_str_equal("nitro", machines[i].name) ||
> -            g_str_equal("nitro-enclave", machines[i].name)) {
> +        if (!strncmp("xenfv", machine->name, 5) ||
> +            g_str_equal("xenpv", machine->name) ||
> +            g_str_equal("xenpvh", machine->name) ||
> +            g_str_equal("vmapple", machine->name) ||
> +            g_str_equal("nitro", machine->name) ||
> +            g_str_equal("nitro-enclave", machine->name)) {
>              continue;
>          }
>          if (!skip_old_versioned ||
> -            !qtest_is_old_versioned_machine(machines[i].name)) {
> -            cb(machines[i].name);
> +            !qtest_is_old_versioned_machine(machine->name)) {
> +            cb(machine->name);
>          }
>      }
>  }
>  
>  char *qtest_resolve_machine_alias(const char *var, const char *alias)
>  {
> -    struct MachInfo *machines;
> -    int i;
> +    MachineInfoList *machines = qtest_get_machines(NULL);

Why drop "var" argument?

> +    MachineInfoList *entry;
>  
> -    machines = qtest_get_machines(var);
> -
> -    for (i = 0; machines[i].name != NULL; i++) {
> -        if (machines[i].alias && g_str_equal(alias, machines[i].alias)) {
> -            return g_strdup(machines[i].name);
> +    for (entry = machines; entry != NULL; entry = entry->next) {
> +        MachineInfo *machine = entry->value;
> +        if (machine->alias && g_str_equal(alias, machine->alias)) {
> +            return g_strdup(machine->name);
>          }
>      }
>  
>      return NULL;
>  }
>  
> -bool qtest_has_machine_with_env(const char *var, const char *machine)
> +bool qtest_has_machine_with_env(const char *var, const char *machname)
>  {
> -    struct MachInfo *machines;
> -    int i;
> +    MachineInfoList *machines = qtest_get_machines(NULL);

same

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


