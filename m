Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB66F606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 16:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SxrJxU9u;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hRvBGT3y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BFJ3pl/E;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aLhACDBk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JEVMBuqGYRUZHVX7sUF3/FQQQjc0SfA7qLtPx47nwBg=; b=SxrJxU9uMpcIerx8Meav4MfIFg
	IKLooyirbDewOp1YTQH9yd4VdnBja6mhNKC4fM7H4hX+TypYuCuQ5dtFYCzK/PZhUzt4rlNPwyLQY
	8kdSkrypok8nzDWCHiJ+UfI5AXgi3e135ioELh2O4Jw05tn5IHDY3l9HOYxhriHRuLZo=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXiFI-000000005N5-2VT7;
	Sun, 29 Nov 2026 16:59:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXiFG-000000005Mv-28lT
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 16:59:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rINGYZ4rGn/R9wPTuDqlRoq0O0P3T5MSOspbxZzTxNI=; b=hRvBGT3y6NPAqecnepDCFZJO/8
 W0hadKnecZDBY+Dt8omWmhWL6MgpW1Wd7zhluX/dUfomibJYudJoeB0/uPLNeb3NqtBx31UodSI65
 rYPAVZSsoulndLnXj1qQybb2RMHrRcFrjN5o5KX4uU4iRcvryp7mOmBqwYgdOZQmGaO8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=rINGYZ4rGn/R9wPTuDqlRoq0O0P3T5MSOspbxZzTxNI=; b=BFJ3pl/Ef+WWA6T98vZljN+9Qm
 YVeVF3vS35seksZngIylDG4NirJny1GBIME2iujXE0yJbpFgkXN8JsFzju1iinJH5ddzxXx1prQPA
 Qa8QWhH4hrAcMRaAownEd2MSLGRz+JVJf8Lv72qS2RUoV+nS23snRC6+XkczB4oLwiEk=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXiFE-000000004L6-1f3M for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 16:59:22 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-491846221ffso8500280f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 08:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795971554; x=1796576354; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rINGYZ4rGn/R9wPTuDqlRoq0O0P3T5MSOspbxZzTxNI=;
 b=aLhACDBknfh+a5H49f6jul//omFPliECnZZkkOBBXP1CZ9Geq78GBNRqWOJpPIiYUp
 QXQ8X94eFzlOh6ujk/lPu8CT8ymeLhorgzPuIDcW72+2gxy79hgC7JZtf/F7Vn3ORHJ9
 /8hIxxpfTnKGtuV+DX49f8QLOQiuOPxeLLFe/AfMmSnJeISxqJvvePdAMPd50iSpht2a
 MXuhXtobShfm4t/hljbC+gdTRktt6Iqv72flHv2cFHO/cc70paTu7hFsF6zpxyfLuUTI
 bkqEeiH3kF9V3IX3eB27+/69F4fouY6rWDKBWCBEFp6FzIGEK2mQisCWzQTDP4rL+OJn
 E7GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795971554; x=1796576354;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=rINGYZ4rGn/R9wPTuDqlRoq0O0P3T5MSOspbxZzTxNI=;
 b=nIL3YKvysMXcZJChqKySE/I9yN0dnA9DTxaVcUIb9GPELmsx9UFM3WhShQbjyGsf2d
 zLcXXu8rgvt2ScAHGp1B45wZBpuH3tPr0ds3o5UWS9Il0sUoRccBratzl4eM8mgMR+qQ
 aAl+PDO14z1Um8asLqley1urSnByl2VE29RYjCnY0lQyqdpiI7jn6thyCXJWLdd5ylns
 OHYRU6oAr7jByXuWbPw1Xfa5V/ZNgL2b0hgap1RZKzovHZ6G5bH+l3HrOkCdn64TNHW8
 NCfW8OQU1dXaxLLELwQBIj92khS6bCDj1184xc4xbo/p9vtdIqs7zoRSJr7CLa+00TxW
 ZSqA==
X-Forwarded-Encrypted: i=1;
 AL+hErEb6I+FogrUDorEJt+SEN71odWoUusnEOitINQw1wyjvK8scSQHHVVT0Aa6jL0rdClxmXptP8Gunk6J9sM/@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/rPlBAYRpJApaNqLVLCvh8zAQjOf1tvt3ZlVxZeB4HJFZriRz5
 ySK/Hb7wrIP8/A5fiPZ+O51Fl2+TG8II5u5kVW+EnylTIfD5wjdpi7IdZONyI68LiFxjCCEJedA
 h1QaAb6vaWo3QsAD8AhtGqLrahd0uUt5p3Bl7N1yt+uzTifHBZK6o4BFJd48FqkotUKm3
X-Gm-Gg: AZFdTZdWrmCDBEcwRTKuMvQhM1Don7fxljIJ4a0zg3JhF1qcM6vIJjWIFmZQR0YU1rL
 dksxzC7YHmZfwRYhKurlUUj6FQ1o60gTs9DrgTgu1ebX5G8qk8p51Fi59/YPSirBKCl0DxKAP9J
 CsTeWhmzk1lEtY8CVcGdkfvQW4Hahr6Kf1axe5L9z9Tju07iW/jUtX4W4NaQ0huWJ29WyI7lyiU
 fUsDINvGqMqw+3xhaEr6WQFEzmG0U9sQ/FXTpQ/leGyUF8r6GvoBQgO+DC+iMtGzsHY55RPxiFc
 D1hq4EdroRKTwn3dlhHzi3gqTIZt6mJA7TlE0Y46MEYxvDHmyBuYCOH5r3AUDnnxp76U4IRatv5
 qn8Ujswgzzv73KEWz/rOCRGGO3R0rKLGqfhVAADQZebl8QqiaaEcSj4ho+lVKMlANH/sjPpv45F
 hALm7048d4zUd7vlkJzziwWXNVjMuBFxINoiJ6qLv1g3b4q4Bdh65qRAZgFWHXIqM6ZZwZ5B8tf
 dgQrKQIJwzv/z7/c0edZX7TfdUuV7CG4WQ8hjcUBeVFa9ZkIL4GVGPtyXldZmAx4W/4qcO4zxLl
 23ByQAhZoFIiSSVw84qbr3taoCBmXvlWaiMuOVrcmF78sJhtgWmYHq2ZfMQSUQEOIxLraZlYKzx
 eWktUpXyg/PVuSLtnc15uqdHv1RKX2sQfsyKM+bYAg/G+CLHc1qommcCt4UlWAs1jRqcHOLcBBw
 6QMgzw5ID/Eoj4MX4=
X-Received: by 2002:adf:e00f:0:10b0:491:d224:aa78 with SMTP id
 ffacd0b85a97d-4abb27275e7mr43478648f8f.26.1795971553724; 
 Sun, 29 Nov 2026 08:59:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b5f6sm55914258f8f.34.2026.11.29.08.59.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 08:59:13 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 16:59:13 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ia6731f4e8ebe8b5ac78ec17045b515b6cc9ea016
X-Gerrit-Change-Number: 2362
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2362?usp=email>
X-Gerrit-Commit: 302d7922923509cccc912622c6a523de6119510b
In-Reply-To: <gerrit.1795790938000.Ia6731f4e8ebe8b5ac78ec17045b515b6cc9ea016@gerrit.openvpn.net>
References: <gerrit.1795790938000.Ia6731f4e8ebe8b5ac78ec17045b515b6cc9ea016@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1NzkwOTM4MDAwLklhNjczMWY0ZThlYmU4YjVhYzc4ZWMxNzA0NWI1MTViNmNjOWVhMDE2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <caf3fe4790ccdca36d375edece957cb32862145f-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXiFE-000000004L6-1f3M
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: openvpn: unload
 providers before freeing the options
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4793794756926103862=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4793794756926103862==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="nAPUf5/AwyU="; charset=UTF-8

--nAPUf5/AwyU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2362?usp=3Demail )

Change subject: openvpn: unload providers b=
efore freeing the options
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

openvpn: unload providers before freeing the options

uninit_=
early() passes the --providers names to crypto_unload_provider(),
but unini=
t_options() has already freed them along with the options gc=2E
Call uninit=
_early() first=2E

Change-Id: Ia6731f4e8ebe8b5ac78ec17045b515b6cc9ea016
Sig=
ned-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Frank Lichten=
held <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2362
Message-Id: <20261127181312=2E25173-1-gert@greenie=2Emuc=2E=
de>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=
=2Enet/msg42097=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede=
>
---
M src/openvpn/openvpn=2Ec
1 file changed, 1 insertion(+), 1 deletion(=
-)




diff --git a/src/openvpn/openvpn=2Ec b/src/openvpn/openvpn=2Ec
index=
 2278266=2E=2Ed9a7c85 100644
--- a/src/openvpn/openvpn=2Ec
+++ b/src/openvp=
n/openvpn=2Ec
@@ -330,9 +330,9 @@
             } while (signal_reset(c=2Esi=
g, SIGUSR1) =3D=3D SIGUSR1);
 
             env_set_destroy(c=2Ees);
+     =
       uninit_early(&c);
             uninit_options(&c=2Eoptions);
       =
      gc_reset(&c=2Egc);
-            uninit_early(&c);
         } while (s=
ignal_reset(c=2Esig, SIGHUP) =3D=3D SIGHUP);
     }
 

-- 
To view, visit h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2362?usp=3Demail
To unsubscribe, =
or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit=
-Branch: master
Gerrit-Change-Id: Ia6731f4e8ebe8b5ac78ec17045b515b6cc9ea016=

Gerrit-Change-Number: 2362
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Co=
jocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>=

Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--nAPUf5/AwyU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2362?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">openvpn: unload providers before f=
reeing the options<br><br>uninit_early() passes the --providers names to cr=
ypto_unload_provider(),<br>but uninit_options() has already freed them alon=
g with the options gc=2E<br>Call uninit_early() first=2E<br><br>Change-Id: =
Ia6731f4e8ebe8b5ac78ec17045b515b6cc9ea016<br>Signed-off-by: Razvan Cojocaru=
 &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lic=
htenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2362<br>Message-Id: &lt;20261127181312=2E25173-1-gert@greenie=2Emuc=2Ede&=
gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcefo=
rge=2Enet/msg42097=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/openvpn=2Ec<br>1 file changed, 1 in=
sertion(+), 1 deletion(-)<br><br></pre>
<pre style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/openvpn=
=2Ec b/src/openvpn/openvpn=2Ec</span><br><span>index 2278266=2E=2Ed9a7c85 1=
00644</span><br><span>--- a/src/openvpn/openvpn=2Ec</span><br><span>+++ b/s=
rc/openvpn/openvpn=2Ec</span><br><span>@@ -330,9 +330,9 @@</span><br><span>=
             } while (signal_reset(c=2Esig, SIGUSR1) =3D=3D SIGUSR1);</span=
><br><span> </span><br><span>             env_set_destroy(c=2Ees);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            uninit_early(&am=
p;c);</span><br><span>             uninit_options(&amp;c=2Eoptions);</span>=
<br><span>             gc_reset(&amp;c=2Egc);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            uninit_early(&amp;c);</span><br><span> =
        } while (signal_reset(c=2Esig, SIGHUP) =3D=3D SIGHUP);</span><br><s=
pan>     }</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2362?usp=3Demail">change 2362</a>=2E To unsubscribe=
, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2362?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia6731f4e8ebe8b5ac78ec1=
7045b515b6cc9ea016 </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 2362 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div s=
tyle=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>

</body></html>
--nAPUf5/AwyU=--


--===============4793794756926103862==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4793794756926103862==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4793794756926103862==--

